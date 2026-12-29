library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_collector_tb is
end data_collector_tb;

architecture sim of data_collector_tb is
    signal clk           : std_logic := '0';
    signal rx_data       : std_logic_vector (7 downto 0) := x"00";
    signal rx_data_ready : std_logic := '0';
    signal C_value       : std_logic_vector (15 downto 0);
    signal PWM_value     : std_logic_vector (15 downto 0);
    signal done          : boolean := false;
begin

    DUT : entity work.data_collector
    port map (clk, rx_data, rx_data_ready, C_value, PWM_value);

    clk <= not clk after 5 ns when not done else '0';    -- clock stops when done

    test : process
        procedure send (b : in std_logic_vector (7 downto 0)) is
        begin
            rx_data       <= b;
            rx_data_ready <= '1';
            wait for 10 ns;         -- one clock
            rx_data_ready <= '0';
            wait for 30 ns;
        end procedure;
    begin
        send(x"01");    -- digit 0, char 1
        send(x"42");    -- digit 1, char 2
        send(x"23");    -- digit 0, PWM 3
        send(x"64");    -- digit 1, PWM 4

        assert C_value = x"1200" and PWM_value = x"34FF"
            report "FAIL" severity error;
        report "data_collector_tb done";
        done <= true;
        wait;
    end process;

end sim;
