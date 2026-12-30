library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity output_decoder is
    Port
    (
        AN_code     : in  std_logic_vector (1 downto 0);
        C_output    : in  std_logic_vector (7 downto 0);

        an          : out std_logic_vector (3 downto 0);
        seg         : out std_logic_vector (6 downto 0);
        dp          : out std_logic
    );
end output_decoder;

    architecture rtl of output_decoder is
begin

    seg(0) <= C_output(7);
    seg(1) <= C_output(6);
    seg(2) <= C_output(5);
    seg(3) <= C_output(4);
    seg(4) <= C_output(3);
    seg(5) <= C_output(2);
    seg(6) <= C_output(1);
    dp     <= C_output(0);

    with AN_code select
        an <= "0111" when "00",
              "1011" when "01",
              "1101" when "10",
              "1110" when others;

end rtl;