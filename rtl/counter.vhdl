library ieee;

use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity counter is

    generic (
        max : std_ulogic_vector(8 downto 0) := x"145"
    );

    port (
        clk   : in std_logic;
        rst : in std_logic;

        zero_flag : out std_logic
        
    );
end entity counter;

architecture behavioral of counter is
    signal count_down : std_ulogic_vector(8 downto 0);
begin
    process(clk)
    begin
        if(rising_edge(clk)) then
            if(rst = '1') then
                count_down <= max;
                zero_flag <= '0';
            else
                if(count_down = b"000000000") then
                    count_down <= max;
                    zero_flag <= '1';
                else
                    count_down <= count_down - x"1";
                    zero_flag <= '0';
                end if;
            end if;
        end if;
    end process;
end architecture;