----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 12/13/2026 02:43:46 AM
-- Design Name:
-- Module Name: DS2_totaal_project - Behavioral
-- Project Name:
-- Target Devices:
-- Tool Versions:
-- Description:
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

entity DS2_totaal_project is
    generic
    (
        required_frequency : real := 10_000.0
    );
    Port
    (
        clk             : in  std_logic;
        rx_pin          : in  std_logic;

        AN              : out std_logic_vector (1 downto 0);
        C_output        : out std_logic_vector (7 downto 0);

        rx_data         : out std_logic_vector (7 downto 0);
        rx_data_ready   : out std_logic
    );
end DS2_totaal_project;

architecture rtl of DS2_totaal_project is
    signal chip_en                  : std_logic;
    signal rx_data_sig              : std_logic_vector (7 downto 0);
    signal rx_data_ready_sig        : std_logic;

    signal C_pending                : std_logic_vector (15 downto 0) := (others => '0');
    signal PWM_pending              : std_logic_vector (15 downto 0) := (others => '1');
    signal C_input                  : std_logic_vector (15 downto 0) := (others => '0');
    signal PWM_value                : std_logic_vector (15 downto 0) := (others => '1');

    signal byte_count               : integer range 0 to 3 := 0;
    signal bytes_4_ready            : std_logic := '0';
begin

    rx_data         <= rx_data_sig;
    rx_data_ready   <= rx_data_ready_sig;

    byte_process : process (clk)
    begin
        if rising_edge(clk) then
            bytes_4_ready <= '0';

            if rx_data_ready_sig = '1' then
                case rx_data_sig(7 downto 6) is
                    when "00" =>
                        if rx_data_sig(5) = '1' then
                            PWM_pending(15 downto 12) <= rx_data_sig(3 downto 0);
                        else
                            C_pending(15 downto 12)   <= rx_data_sig(3 downto 0);
                        end if;
                    when "01" =>
                        if rx_data_sig(5) = '1' then
                            PWM_pending(11 downto 8)  <= rx_data_sig(3 downto 0);
                        else
                            C_pending(11 downto 8)    <= rx_data_sig(3 downto 0);
                        end if;
                    when "10" =>
                        if rx_data_sig(5) = '1' then
                            PWM_pending(7 downto 4)   <= rx_data_sig(3 downto 0);
                        else
                            C_pending(7 downto 4)     <= rx_data_sig(3 downto 0);
                        end if;
                    when others =>
                        if rx_data_sig(5) = '1' then
                            PWM_pending(3 downto 0)   <= rx_data_sig(3 downto 0);
                        else
                            C_pending(3 downto 0)     <= rx_data_sig(3 downto 0);
                        end if;
                end case;

                if byte_count = 3 then
                    byte_count  <= 0;
                    bytes_4_ready       <= '1';
                else
                    byte_count  <= byte_count + 1;
                end if;
            end if;

            if bytes_4_ready = '1' then
                C_input     <= C_pending;
                PWM_value   <= PWM_pending;
            end if;
        end if;
    end process;

    clk_div : entity work.clock_and_generic
    generic map
    (
        required_frequency => required_frequency
    )
    port map
    (
        clk     => clk,
        chip_en => chip_en
    );

    seg_display : entity work.DS2_7_SEGMENT
    port map
    (
        clk         => clk,
        chip_en     => chip_en,
        AN          => AN,
        PWM_value   => PWM_value,
        C_input     => C_input,
        C_output    => C_output
    );

    uart_rx : entity work.DS2_UART_RX
    port map
    (
        clk             => clk,
        rx_pin          => rx_pin,
        rx_data         => rx_data_sig,
        rx_data_ready   => rx_data_ready_sig
    );

end rtl;