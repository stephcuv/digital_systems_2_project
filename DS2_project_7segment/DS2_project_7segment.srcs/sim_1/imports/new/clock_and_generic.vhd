library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clock_and_generic is
    generic (clock_frequency    : integer := 100_000_000;
             required_frequency : real    := 1.0);
    Port ( clk     : in  STD_LOGIC;
           chip_en : out STD_LOGIC);
end clock_and_generic;

architecture Behavioral of clock_and_generic is
    -- computed at compile time, so real is fine here
    constant required_cycles : integer := integer(real(clock_frequency) / required_frequency);
    -- the counter itself must be an integer to be synthesizable
    signal counter : integer range 0 to required_cycles := 0;
begin
    klok : process(clk)
    begin
        if rising_edge(clk) then
            chip_en <= '0';
            if counter >= required_cycles - 1 then
                counter <= 0;
                chip_en <= '1';
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
end Behavioral;