library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DS2_7_UART_RX_TB is
end DS2_7_UART_RX_TB;

architecture Behavioral of DS2_7_UART_RX_TB is
    signal clk           : std_logic := '0';
    signal rx_pin        : std_logic := '1';    
    signal rx_data       : std_logic_vector (7 downto 0);
    signal rx_data_ready : std_logic;

    signal done : boolean := false;

    -- 1 bit at 115200 baud = 8681 ns
    constant bit_period : time := 8681 ns;

    -- sends 1 byte: start bit, 8 data bits (LSB first), stop bit
    procedure send_byte (
        signal pin : out std_logic;
        data       : in  std_logic_vector (7 downto 0)
    ) is
    begin
        pin <= '0';                             -- start bit
        wait for bit_period;
        for i in 0 to 7 loop
            pin <= data(i);
            wait for bit_period;
        end loop;
        pin <= '1';                             -- stop bit
        wait for bit_period;
    end procedure;

begin
    DUT : entity work.DS2_UART_RX
    port map
    (
        clk           => clk,
        rx_pin        => rx_pin,
        rx_data       => rx_data,
        rx_data_ready => rx_data_ready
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

        send_byte(rx_pin, "01010101");  -- 0x55
        wait for 50 us;

        send_byte(rx_pin, "10100011");  -- 0xA3
        wait for 50 us;

        send_byte(rx_pin, "00000000");  -- 0x00
        wait for 50 us;

        send_byte(rx_pin, "11111111");  -- 0xFF
        wait for 100 us;

        done <= true;
        wait;
    end process;

end Behavioral;