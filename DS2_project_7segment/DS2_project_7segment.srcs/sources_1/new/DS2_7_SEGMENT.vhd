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
    use ieee.numeric_std.all;
    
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
            
            AN      :  out STD_LOGIC_VECTOR (1 downto 0) := "00";
            
            PWM_value : in std_logic_vector (15 downto 0);
            
            C_input  : in std_logic_vector (15 downto 0);
            C_output : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end DS2_7_SEGMENT;
    
    architecture Behavioral of DS2_7_SEGMENT is
        --bijhouden welk segment wordt aangestuurd 
        signal segment_counter      : integer range 0 to 3 := 0;
        
        signal AN_status            : std_logic_vector (1 downto 0) := "00";
        
        signal C_shifted            : std_logic_vector (3 downto 0) := "0000";
        signal current_C            : STD_LOGIC_VECTOR (7 downto 0) := "01100000";
        
        signal PWM_shifted          : std_logic_vector (3 downto 0) := "0000"; 
        signal current_seg_counter  : std_logic_vector (3 downto 0) := "0000"; 
        begin
            klok : process (clk)
        begin
            if rising_edge(clk) then
                if chip_en = '1' then
                    if current_seg_counter = "1111" then
                        current_seg_counter <= "0000";
                        
                        if segment_counter = 3 then
                            segment_counter <= 0;
                        else
                            segment_counter <= segment_counter + 1;
                        end if;
                    else
                        current_seg_counter <= std_logic_vector(unsigned(current_seg_counter) + 1);
                    end if;
                end if;       
            end if; 
        end process;
        
        
            
        
        char_case_process : process(segment_counter, C_input, C_shifted,current_C ,AN_status, PWM_value, current_seg_counter, PWM_shifted)
            begin       
                    case segment_counter is 
                        when 0 => 
                            C_shifted <= C_input(15 downto 12);
                            PWM_shifted <= PWM_value(15 downto 12);
                        when 1 =>
                            C_shifted <= C_input (11 downto 8);
                            PWM_shifted <= PWM_value(11 downto 8);
    
                        when 2 =>
                            C_shifted <= C_input(7 downto 4);
                            PWM_shifted <= PWM_value(7 downto 4);
    
                        when 3 =>
                            C_shifted <= C_input(3 downto 0);
                            PWM_shifted <= PWM_value(3 downto 0);
                   end case;            
                              
                    if   current_seg_counter < PWM_shifted then
                        case segment_counter is 
                            when 0 => 
                                AN_status <= "00";
                                C_output <= current_C;
                            when 1 =>
                                AN_status <= "01";
                                C_output <= current_C;
            
                            when 2 =>
                                AN_status <= "10";
                                C_output <= current_C;
        
                            when 3 =>
                                AN_status <= "11";
                                C_output <= current_C;
        
                            when others =>
                                C_output <= "01100000"; --errorcode
                        end case;
                        else 
                        C_output <= "11111111";
                    end if;
                    AN <= AN_status;
                   
                   
                        case C_shifted is
                        when "0000" => current_C <= "00000011"; -- '0'
                        when "0001" => current_C <= "10011111"; -- '1'
                        when "0010" => current_C <= "00100101"; -- '2'
                        when "0011" => current_C <= "00001101"; -- '3'
                        when "0100" => current_C <= "10011001"; -- '4'
                        when "0101" => current_C <= "01001001"; -- '5'
                        when "0110" => current_C <= "01000001"; -- '6'
                        when "0111" => current_C <= "00011111"; -- '7'
                        when "1000" => current_C <= "00000001"; -- '8'
                        when "1001" => current_C <= "00001001"; -- '9'
                        when others    => current_C <= "01100000"; --erorrcode
                        end case;
                   
        end process;
        
    end Behavioral;
