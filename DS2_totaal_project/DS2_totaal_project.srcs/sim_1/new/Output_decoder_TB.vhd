library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity output_decoder_tb is
end output_decoder_tb;

architecture sim of output_decoder_tb is
    signal AN_code  : std_logic_vector (1 downto 0) := "00";
    signal C_output : std_logic_vector (7 downto 0) := "00000000";
    signal an       : std_logic_vector (3 downto 0);
    signal seg      : std_logic_vector (6 downto 0);
    signal dp       : std_logic;
begin

    DUT : entity work.output_decoder
    port map (AN_code, C_output, an, seg, dp);

    test : process
    begin
        AN_code  <= "00";
        C_output <= "10000000";
        wait for 10 ns;
        assert an = "0111" and seg = "0000001" and dp = '0' report "FAIL 1" severity error;

        AN_code  <= "01";
        C_output <= "00000001";
        wait for 10 ns;
        assert an = "1011" and seg = "0000000" and dp = '1' report "FAIL 2" severity error;

        AN_code  <= "10";
        C_output <= "11000000";
        wait for 10 ns;
        assert an = "1101" and seg = "0000011" and dp = '0' report "FAIL 3" severity error;

        AN_code  <= "11";
        C_output <= "11111111";
        wait for 10 ns;
        assert an = "1110" and seg = "1111111" and dp = '1' report "FAIL 4" severity error;

        report "output_decoder_tb done";
        wait;
    end process;

end sim;
