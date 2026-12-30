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
        RsRx            : in  std_logic;

        an              : out std_logic_vector (3 downto 0);
        seg             : out std_logic_vector (6 downto 0);
        dp              : out std_logic

    );
end DS2_totaal_project;

architecture rtl of DS2_totaal_project is
    signal chip_en              : std_logic;
    signal AN_code              : std_logic_vector (1 downto 0);
    signal C_output             : std_logic_vector (7 downto 0);
    signal rx_data_sig          : std_logic_vector (7 downto 0);
    signal rx_data_ready_sig    : std_logic;
    signal C_input              : std_logic_vector (15 downto 0);
    signal PWM_value            : std_logic_vector (15 downto 0);
begin

    uart_rx : entity work.DS2_UART_RX
    port map
    (
        clk             => clk,
        rx_pin          => RsRx,
        rx_data         => rx_data_sig,
        rx_data_ready   => rx_data_ready_sig
    );  

    collector : entity work.data_collector
    port map
    (
        clk             => clk,
        rx_data         => rx_data_sig,
        rx_data_ready   => rx_data_ready_sig,
        C_value         => C_input,
        PWM_value       => PWM_value
    );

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
        AN          => AN_code,
        PWM_value   => PWM_value,
        C_input     => C_input,
        C_output    => C_output
    );

    decoder : entity work.output_decoder
    port map
    (
        AN_code         => AN_code,
        C_output        => C_output,
        an              => an,
        seg             => seg,
        dp              => dp
    );

end rtl;