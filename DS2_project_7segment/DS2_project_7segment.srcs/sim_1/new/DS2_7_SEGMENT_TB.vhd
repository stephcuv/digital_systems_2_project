library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DS2_7_SEGMENT_TB is
end DS2_7_SEGMENT_TB;

architecture Behavioral of DS2_7_SEGMENT_TB is
    signal clk      : std_logic := '0';
    signal chip_en  : std_logic := '0';

    signal C_input      : std_logic_vector (15 downto 0) := "0000000000000000";
    signal AN       : std_logic_vector (1 downto 0);
    signal C_output : std_logic_vector (7 downto 0);
begin
    DUT : entity work.DS2_7_SEGMENT
    port map
    (
        clk      => clk,
        chip_en  => chip_en,
        C_input  => C_input,
        AN       => AN,
        C_output => C_output
    );

    clk_process : process
    begin
        while now < 300 ns loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

    test_process : process
    begin
        chip_en <= '1';
        C_input <= "0000000100100011";  -- 0 1 2 3
        wait for 100 ns;

        C_input <= "0100010101100111";  -- 4 5 6 7 
        wait for 100 ns;
         C_input <= "1000100111111111";  -- 8 9 invalid invalid
        wait for 100 ns;

        chip_en <= '0';
        wait for 100 ns;

        wait;
    end process;
    
end Behavioral;