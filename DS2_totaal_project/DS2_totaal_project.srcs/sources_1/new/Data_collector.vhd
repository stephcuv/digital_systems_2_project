library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_collector is
    Port
    (
        clk             : in  std_logic;
        rx_data         : in  std_logic_vector (7 downto 0);
        rx_data_ready   : in  std_logic;

        C_value         : out std_logic_vector (15 downto 0);
        PWM_value       : out std_logic_vector (15 downto 0)
    );
end data_collector;

architecture rtl of data_collector is
    signal C_pending        : std_logic_vector (15 downto 0) := (others => '0');
    signal PWM_pending      : std_logic_vector (15 downto 0) := (others => '1');
    signal C_input          : std_logic_vector (15 downto 0) := (others => '0');
    signal PWM_reg          : std_logic_vector (15 downto 0) := (others => '1');

    signal byte_count       : integer range 0 to 3 := 0;
    signal bytes_4_ready    : std_logic := '0';
begin

    C_value   <= C_input;
    PWM_value <= PWM_reg;

    byte_process : process (clk)
    begin
        if rising_edge(clk) then
            bytes_4_ready <= '0';

            if rx_data_ready = '1' then
                case rx_data(7 downto 6) is
                    when "00" =>
                        if rx_data(5) = '1' then
                            PWM_pending(15 downto 12) <= rx_data(3 downto 0);
                        else
                            C_pending(15 downto 12)   <= rx_data(3 downto 0);
                        end if; 
                    when "01" =>
                        if rx_data(5) = '1' then
                            PWM_pending(11 downto 8)  <= rx_data(3 downto 0);
                        else
                            C_pending(11 downto 8)    <= rx_data(3 downto 0);
                        end if;
                    when "10" =>
                        if rx_data(5) = '1' then
                            PWM_pending(7 downto 4)   <= rx_data(3 downto 0);
                        else
                            C_pending(7 downto 4)     <= rx_data(3 downto 0);
                        end if;
                    when others =>
                        if rx_data(5) = '1' then
                            PWM_pending(3 downto 0)   <= rx_data(3 downto 0);
                        else
                            C_pending(3 downto 0)     <= rx_data(3 downto 0);
                        end if;
                end case;

                if byte_count = 3 then
                    byte_count  <= 0;
                    bytes_4_ready       <= '1';
                else
                    byte_count  <= byte_count + 1;
                end if;
            end if;

            if bytes_4_ready = '1' then
                C_input     <= C_pending;
                PWM_reg     <= PWM_pending;
            end if;
        end if;
    end process;

end rtl;