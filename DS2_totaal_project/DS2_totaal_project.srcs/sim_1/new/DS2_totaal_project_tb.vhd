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

        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        wait for 50 us;

        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        wait for 50 us;

        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        wait for 50 us;

        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        wait for 50 us;

        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        wait for 50 us;

        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '0';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        rx_pin <= '1';  wait for bit_period;
        wait for 200 us;

        done <= true;
        wait;
    end process;

end Behavioral;