----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/07/2026 08:47:12 AM
-- Design Name: 
-- Module Name: DS2_7_SEGMENT - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DS2_7_SEGMENT is

    Port 
    (
        clk      : in STD_LOGIC;
        chip_en  : in STD_LOGIC;
        
        C0       : in std_logic_vector (6 downto 0);
        C1       : in std_logic_vector (6 downto 0);
        C2       : in std_logic_vector (6 downto 0);
        C3       : in std_logic_vector (6 downto 0);

        
        AN       : out STD_LOGIC_VECTOR (3 downto 0);
        C_output : out STD_LOGIC_VECTOR (7 downto 0)
    );
end DS2_7_SEGMENT;

architecture Behavioral of DS2_7_SEGMENT is
    signal counter      : integer range 0 to 3 := 0;
    signal current_C    : STD_LOGIC_VECTOR (7 downto 0);
    
    
    begin
        klok : process (clk)
            function ascii_to_char (c : std_logic_vector (6 downto 0) ) return std_logic_vector is 
                begin    --active low logic
                    case c is
                    when "0110000" => return "00000011"; -- '0'
                    when "0110001" => return "10011111"; -- '1'
                    when "0110010" => return "00100101"; -- '2'
                    when "0110011" => return "00001101"; -- '3'
                    when "0110100" => return "10011001"; -- '4'
                    when "0110101" => return "01001001"; -- '5'
                    when "0110110" => return "01000001"; -- '6'
                    when "0110111" => return "00011111"; -- '7'
                    when "0111000" => return "00000001"; -- '8'
                    when "0111001" => return "00001001"; -- '9'
                    when others    => return "01100000"; --erorrcode
                    end case;
                end function;
            
    begin
        if rising_edge(clk) then
            if chip_en = '1' then
                counter <= counter + 1;
                if counter = 3 then 
                    counter <= 0;
                end if;
            end if;
                case counter is 
                
                when 0 => 
                    AN <= "0001";
                    C_output <= ascii_to_char(C0);
                when 1 =>
                    AN <= "0010";
                    C_output <= ascii_to_char(C1);

                when 2 =>
                    AN <= "0100";

                    C_output <= ascii_to_char(C2);

                when 3 =>
                    AN <= "1000";
                    C_output <= ascii_to_char(C3);

                when others =>
                    C_output <= "01100000";
                end case;
        end if; 
    end process;

    
end Behavioral;
