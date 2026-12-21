#!/bin/bash
# Usage: ./test_script_serialcomm.sh [port] [seconds_between_updates]
# Example: sudo ./test_script_serialcomm.sh /dev/ttyUSB1 0.5
#
# Parts:
#   1  characters 0-F on all digits at once
#   2  PWM 0-15 on all digits at once
#   3  different PWM per digit
#   4  characters 0-F per digit, one digit at a time
#   5  PWM 0-15 per digit, one digit at a time
#   6  packages with a different character on every digit
#   7  loops forever (Ctrl+C to stop): changes the PWM of one digit and the
#      character of another digit in every package, with random values

PORT="${1:-/dev/ttyUSB1}"
DELAY="${2:-0.5}"
BAUD=115200

if [ ! -e "$PORT" ]; then
    echo "Port $PORT not found. Check with: ls -l /dev/ttyUSB*"
    exit 1
fi

if [ ! -w "$PORT" ]; then
    echo "No write access to $PORT. Run with sudo, or add yourself to the plugdev group."
    exit 1
fi

# keep the port open for the whole script so the settings below stay active
exec 3>"$PORT"

if [ -c "$PORT" ]; then
    if ! stty -F "$PORT" "$BAUD" cs8 -parenb -cstopb raw -echo -crtscts; then
        echo "Could not set the baud rate on $PORT"
        exit 1
    fi
    echo "Port $PORT set to $BAUD baud, 8 data bits, no parity, 1 stop bit"
else
    echo "Warning: $PORT is not a serial port, baud rate not set (test mode)"
fi

# ---------------------------------------------------------------- helpers

# state the display should currently have (index 0 = leftmost digit)
CHARS=(0 0 0 0)
PWMS=(15 15 15 15)

# send_package b0 b1 b2 b3  (4 bytes = one update of the display)
send_package() {
    local fmt=""
    local b
    for b in "$@"; do
        fmt+=$(printf '\\x%02x' "$b")
    done
    printf "$fmt" >&3
}

# byte format: bits 7-6 = digit, bit 5 = 0 character / 1 PWM, bit 4 unused, bits 3-0 = value
char_byte() { echo $(( ($1 << 6) | $2 )); }
pwm_byte()  { echo $(( ($1 << 6) | 0x20 | $2 )); }

wait_step() { sleep "$DELAY"; }

# send the full state: 4 character bytes (the PWM stays as the FPGA has it)
send_chars() {
    send_package "$(char_byte 0 ${CHARS[0]})" "$(char_byte 1 ${CHARS[1]})" \
                 "$(char_byte 2 ${CHARS[2]})" "$(char_byte 3 ${CHARS[3]})"
}

# send the full state: 4 PWM bytes (the characters stay as the FPGA has them)
send_pwms() {
    send_package "$(pwm_byte 0 ${PWMS[0]})" "$(pwm_byte 1 ${PWMS[1]})" \
                 "$(pwm_byte 2 ${PWMS[2]})" "$(pwm_byte 3 ${PWMS[3]})"
}

set_all_chars() { CHARS=($1 $1 $1 $1); send_chars; }
set_all_pwm()   { PWMS=($1 $1 $1 $1);  send_pwms;  }

# set_chars a b c d  -> different character on every digit
set_chars() { CHARS=($1 $2 $3 $4); send_chars; }

# set_pwms a b c d   -> different PWM on every digit
set_pwms() { PWMS=($1 $2 $3 $4); send_pwms; }

# change_mixed pwm_digit pwm_value char_digit char_value
# One package of exactly 4 bytes: the PWM of one digit and the character of another
# digit change. The other two bytes just repeat the character the other two digits
# already show, so those digits do not change.
change_mixed() {
    local pd=$1 pv=$2 cd=$3 cv=$4
    local bytes=("$(pwm_byte $pd $pv)" "$(char_byte $cd $cv)")
    local d
    PWMS[$pd]=$pv
    CHARS[$cd]=$cv
    for d in 0 1 2 3; do
        if [ "$d" -ne "$pd" ] && [ "$d" -ne "$cd" ]; then
            bytes+=("$(char_byte $d ${CHARS[$d]})")
        fi
    done
    # if pd == cd only 2 digits were handled, pad up to 4 bytes with other characters
    for d in 0 1 2 3; do
        [ ${#bytes[@]} -ge 4 ] && break
        if [ "$d" -ne "$cd" ]; then
            bytes+=("$(char_byte $d ${CHARS[$d]})")
        fi
    done
    send_package "${bytes[@]}"
}

hex() { printf '%X' "$1"; }

# ---------------------------------------------------------------- tests

echo "Part 1: characters 0-F on all digits"
set_all_pwm 15
wait_step
for v in $(seq 0 15); do
    printf "  character %X\n" "$v"
    set_all_chars "$v"
    wait_step
done

echo "Part 2: PWM 0-15 on all digits (display shows 8888)"
set_all_chars 8
wait_step
for v in $(seq 0 15); do
    printf "  PWM %d\n" "$v"
    set_all_pwm "$v"
    wait_step
done
set_all_pwm 15

echo "Part 3: different PWM per digit (15, 10, 5, 0)"
set_pwms 15 10 5 0
wait_step
wait_step
set_all_pwm 15

echo "Part 6: a different character on every digit"
for pattern in "1 2 3 4" "5 6 7 8" "9 10 11 12" "13 14 15 0" \
               "12 10 15 14" "11 14 14 15" "15 10 13 14" "13 14 10 13" \
               "0 15 15 0" "8 8 8 8"; do
    set -- $pattern
    printf "  %X%X%X%X\n" "$1" "$2" "$3" "$4"
    set_chars "$1" "$2" "$3" "$4"
    wait_step
done

echo "Part 7: random PWM change on one digit + character change on another, looping (Ctrl+C to stop)"
set_chars 1 2 3 4
set_all_pwm 15
wait_step

# on Ctrl+C / kill: restore full brightness, show 1234 and close the port
cleanup() {
    echo
    echo "Stopped: back to full brightness, showing 1234"
    set_all_pwm 15
    set_chars 1 2 3 4
    exec 3>&-
    exit 0
}
trap cleanup INT TERM

round=0
while true; do
    round=$((round + 1))
    pd=$((RANDOM % 4))                       # digit whose PWM changes
    cd=$(( (pd + 1 + RANDOM % 3) % 4 ))      # a different digit whose character changes
    pv=$((RANDOM % 16))
    cv=$((RANDOM % 16))
    # skip values that would not change anything visible
    [ "$pv" -eq "${PWMS[$pd]}" ] && pv=$(( (pv + 1 + RANDOM % 15) % 16 ))
    [ "$cv" -eq "${CHARS[$cd]}" ] && cv=$(( (cv + 1 + RANDOM % 15) % 16 ))
    change_mixed "$pd" "$pv" "$cd" "$cv"
    printf "  #%d: PWM digit %d -> %d, char digit %d -> %X   (display %s, PWM %s)\n" \
        "$round" "$pd" "$pv" "$cd" "$cv" \
        "$(hex ${CHARS[0]})$(hex ${CHARS[1]})$(hex ${CHARS[2]})$(hex ${CHARS[3]})" \
        "${PWMS[*]}"
    wait_step
done
