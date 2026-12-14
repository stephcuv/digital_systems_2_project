#!/bin/bash
# Usage: ./uart_test.sh [port] [seconds_between_updates]
# Example: sudo ./uart_test.sh /dev/ttyUSB1 2

PORT="${1:-/dev/ttyUSB1}"
DELAY="${2:-2}"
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

set_all_chars() {
    send_package "$(char_byte 0 $1)" "$(char_byte 1 $1)" "$(char_byte 2 $1)" "$(char_byte 3 $1)"
}

set_all_pwm() {
    send_package "$(pwm_byte 0 $1)" "$(pwm_byte 1 $1)" "$(pwm_byte 2 $1)" "$(pwm_byte 3 $1)"
}

echo "Part 1: characters 0-F on all digits (A-F show the error pattern)"
set_all_pwm 15
sleep "$DELAY"
for v in $(seq 0 15); do
    printf "  character %X\n" "$v"
    set_all_chars "$v"
    sleep "$DELAY"
done

echo "Part 2: PWM 0-15 on all digits (display shows 8888)"
set_all_chars 8
sleep "$DELAY"
for v in $(seq 0 15); do
    printf "  PWM %d\n" "$v"
    set_all_pwm "$v"
    sleep "$DELAY"
done

echo "Part 3: different PWM per digit (15, 10, 5, 0)"
send_package "$(pwm_byte 0 15)" "$(pwm_byte 1 10)" "$(pwm_byte 2 5)" "$(pwm_byte 3 0)"
sleep $(( DELAY * 2 ))

echo "Done: back to full brightness, showing 1234"
set_all_pwm 15
send_package "$(char_byte 0 1)" "$(char_byte 1 2)" "$(char_byte 2 3)" "$(char_byte 3 4)"

exec 3>&-
