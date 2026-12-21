library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DS2_totaal_project_tb is
end DS2_totaal_project_tb;

architecture Behavioral of DS2_totaal_project_tb is
    signal clk           : std_logic := '0';
    signal rx_pin        : std_logic := '1';

    signal AN            : std_logic_vector (3 downto 0);
    signal seg           : std_logic_vector (6 downto 0);
    signal dp            : std_logic;

    signal done : boolean := false;

    constant bit_period : time := 8681 ns;

begin
    DUT : entity work.DS2_totaal_project
    generic map
    (
        required_frequency => 1_000_000.0
    )
    port map
    (
        clk           => clk,
        RsRx          => rx_pin,
        an            => AN,
        seg           => seg,
        dp            => dp
    );

    clk_process : process
    begin
        while not done loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

    test_process : process
    begin
        wait for 100 us;

-- Format (MSB first): start '0' | seg(2) | mode(1: '1'=PWM, '0'=char) | unused(0) | nibble(4) | stop '1'
-- 16 blocks: char 0..F on digit (n mod 4), each followed by a PWM byte (value n) for that digit.


        ---------------- char 0 ----------------
        -- digit 0: char 0  (bits 00 0 0 0000)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 0: PWM = 0  (bits 00 1 0 0000)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 1 ----------------
        -- digit 1: char 1  (bits 01 0 0 0001)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 1: PWM = 1  (bits 01 1 0 0001)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 2 ----------------
        -- digit 2: char 2  (bits 10 0 0 0010)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 2: PWM = 2  (bits 10 1 0 0010)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 3 ----------------
        -- digit 3: char 3  (bits 11 0 0 0011)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 3: PWM = 3  (bits 11 1 0 0011)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 4 ----------------
        -- digit 0: char 4  (bits 00 0 0 0100)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 0: PWM = 4  (bits 00 1 0 0100)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 5 ----------------
        -- digit 1: char 5  (bits 01 0 0 0101)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 1: PWM = 5  (bits 01 1 0 0101)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 6 ----------------
        -- digit 2: char 6  (bits 10 0 0 0110)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 2: PWM = 6  (bits 10 1 0 0110)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 7 ----------------
        -- digit 3: char 7  (bits 11 0 0 0111)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 3: PWM = 7  (bits 11 1 0 0111)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 8 ----------------
        -- digit 0: char 8  (bits 00 0 0 1000)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 0: PWM = 8  (bits 00 1 0 1000)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char 9 ----------------
        -- digit 1: char 9  (bits 01 0 0 1001)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 1: PWM = 9  (bits 01 1 0 1001)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char A ----------------
        -- digit 2: char A  (bits 10 0 0 1010)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 2: PWM = A  (bits 10 1 0 1010)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char B ----------------
        -- digit 3: char B  (bits 11 0 0 1011)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 3: PWM = B  (bits 11 1 0 1011)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char C ----------------
        -- digit 0: char C  (bits 00 0 0 1100)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 0: PWM = C  (bits 00 1 0 1100)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char D ----------------
        -- digit 1: char D  (bits 01 0 0 1101)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 1: PWM = D  (bits 01 1 0 1101)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char E ----------------
        -- digit 2: char E  (bits 10 0 0 1110)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 2: PWM = E  (bits 10 1 0 1110)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        ---------------- char F ----------------
        -- digit 3: char F  (bits 11 0 0 1111)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 2 * bit_period;
        -- digit 3: PWM = F  (bits 11 1 0 1111)
        rx_pin <= '0';  wait for bit_period;  -- start
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;  -- stop
        wait for 20 * bit_period;

        done <= true;
        wait;
    end process;

end Behavioral;