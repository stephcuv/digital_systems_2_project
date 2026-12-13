----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/10/2026 10:09:05 AM
-- Design Name: 
-- Module Name: DS2_UART_RX - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: UART receiver, 8 data bits, no parity, 1 stop bit
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DS2_UART_RX is
    generic
    (
        clk_freq        : integer := 100_000_000;
        baudrate        : integer := 115_200
    );
    Port
    (
        clk             : in  std_logic;
        rx_pin          : in  std_logic;

        rx_data         : out std_logic_vector (7 downto 0) := (others => '0');
        rx_data_ready   : out std_logic := '0'
    );
end DS2_UART_RX;

architecture Behavioral of DS2_UART_RX is
    constant bit_time       : integer := (clk_freq + baudrate/2) / baudrate;
    signal clk_counter      : integer range 0 to 2*bit_time := 0;
    signal teller           : integer range 0 to 7 := 0;
    signal shift_reg        : std_logic_vector (7 downto 0) := (others => '0');

    --  synchronizer for the asynchronous rx_pin
    signal rx_sync1         : std_logic := '1';
    signal rx_sync          : std_logic := '1';

    type state_t is (idle, rx_start_check, receive_data, teller_inc, stop_check, stop_check_ok, stop_check_failed, wait_05_bit);
    signal state : state_t := idle;
begin
    klok : process (clk)
    begin
        if rising_edge(clk) then
            rx_sync1      <= rx_pin;
            rx_sync       <= rx_sync1;
            rx_data_ready <= '0';                   
            clk_counter   <= clk_counter + 1;       

            case state is
                when idle =>
                    clk_counter <= 0;
                    teller      <= 0;
                    if rx_sync = '0' then
                        state <= rx_start_check;
                    end if;

                when rx_start_check =>
                    if clk_counter = bit_time/2 and rx_sync = '1' then
                        state <= idle;                          
                    elsif clk_counter >= (bit_time + bit_time/2) - 2 then
                        clk_counter <= 0;
                        state       <= receive_data;            
                    end if;

                when receive_data =>
                    shift_reg(teller) <= rx_sync;
                    clk_counter       <= 0;
                    if teller < 7 then
                        state <= teller_inc;
                    else
                        state <= stop_check;
                    end if;
                when teller_inc =>                              
                    if clk_counter >= bit_time - 2 then
                        clk_counter <= 0;
                        teller      <= teller + 1;
                        state       <= receive_data;
                    end if;

                when stop_check =>                              
                    if clk_counter >= bit_time - 1 then
                        clk_counter <= 0;
                        if rx_sync = '1' then
                            state <= stop_check_ok;
                        else
                            state <= stop_check_failed;
                        end if;
                    end if;

                when stop_check_ok =>
                    clk_counter   <= 0;
                    rx_data       <= shift_reg;  
                    shift_reg     <= "00000000";              
                    rx_data_ready <= '1';
                    state         <= wait_05_bit;

                when stop_check_failed =>                       
                    clk_counter <= 0;
                    state       <= wait_05_bit;

                when wait_05_bit =>                             
                    if clk_counter >= bit_time/2 then
                        clk_counter <= 0;
                        state       <= idle;
                    end if;
            end case;
        end if;
    end process;

end Behavioral;