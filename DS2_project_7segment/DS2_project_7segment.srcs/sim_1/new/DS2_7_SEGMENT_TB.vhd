library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DS2_7_SEGMENT_TB is
end DS2_7_SEGMENT_TB;

architecture Behavioral of DS2_7_SEGMENT_TB is
    signal clk      : std_logic := '0';
    signal chip_en  : std_logic := '0';

    signal C0       : std_logic_vector (6 downto 0) := "0000000";
    signal C1       : std_logic_vector (6 downto 0) := "0000000";
    signal C2       : std_logic_vector (6 downto 0) := "0000000";
    signal C3       : std_logic_vector (6 downto 0) := "0000000";
    signal AN       : std_logic_vector (3 downto 0);
    signal C_output : std_logic_vector (7 downto 0);
begin
    DUT : entity work.DS2_7_SEGMENT
    port map
    (
        clk      => clk,
        chip_en  => chip_en,
        C0       => C0,
        C1       => C1,
        C2       => C2,
        C3       => C3,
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
        C0 <= "0110000"; C1 <= "0110001"; C2 <= "0110010"; C3 <= "0110011";  -- 0 2 3 4
        wait for 100 ns;

        C0 <= "0110100"; C1 <= "0110101"; C2 <= "0110110"; C3 <= "1111111";  -- 5 6 7, invalid -> error code
        wait for 100 ns;

        chip_en <= '0';
        wait for 100 ns;

        wait;
    end process;
end Behavioral;