library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clock_and_generic_tb is
end clock_and_generic_tb;

architecture Behavioral of clock_and_generic_tb is
    signal clk      : std_logic := '0';
    signal chip_en  : std_logic := '0';    
begin

    DUT : entity work.clock_and_generic
        generic map(
            clock_frequency    => 5,
            required_frequency => 0.5
        )
        port map(  
            clk     => clk,
            chip_en => chip_en 
        );    

    clk_process : process
    begin
        while now < 2 us loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

end Behavioral;