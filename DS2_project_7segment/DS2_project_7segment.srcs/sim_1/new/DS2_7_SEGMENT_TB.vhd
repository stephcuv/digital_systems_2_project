library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DS2_7_SEGMENT_TB is
end DS2_7_SEGMENT_TB;

architecture Behavioral of DS2_7_SEGMENT_TB is
    signal clk      : std_logic := '0';
    signal chip_en  : std_logic := '1';   -- constant enable

    signal C_input      : std_logic_vector (15 downto 0) := "0000000000000000";
    signal AN       : std_logic_vector (1 downto 0);
    signal C_output : std_logic_vector (7 downto 0);
    
    signal PWM_value : std_logic_vector (15 downto 0) := "1111111111111111";

    signal done : boolean := false;
    
begin
    DUT : entity work.DS2_7_SEGMENT
    port map
    (
        clk      => clk,
        chip_en  => chip_en,
        C_input  => C_input,
        AN       => AN,
        C_output => C_output,
        PWM_value => PWM_value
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

    -- one digit = 16 clocks = 160 ns, all 4 digits = 640 ns
    -- every phase lasts 1280 ns (2 full scans)
    test_process : process
    begin
        C_input <= "0000000100100011";  -- 0 1 2 3
        PWM_value <= "1111111111111111";
        wait for 1280 ns;

        C_input <= "0100010101100111";  -- 4 5 6 7 
        PWM_value <= "0111011101110111";
        wait for 1280 ns;

        C_input <= "1000100111111111";  -- 8 9 invalid invalid
        PWM_value <= "0011001100110011";
        wait for 1280 ns;

        C_input <= "0000000100100011";  -- 0 1 2 3, different PWM per digit
        PWM_value <= "1111000001110011";
        wait for 1280 ns;

        done <= true;
        wait;
    end process;
    
end Behavioral;