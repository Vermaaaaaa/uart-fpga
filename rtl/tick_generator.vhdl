library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;


entity tick_generator is
    generic (
        clk_freq : INTEGER := 50000000;
        baud : INTEGER := 9600;
        oversample : INTEGER := 16
    );

    port (
        clk   : in std_logic;
        rst : in std_logic;
        
        pulse_out : out std_logic
    );

end entity tick_generator;

architecture behavioral of tick_generator is
begin
    counter : entity work.counter(behavioral)
    generic map (
        max => std_ulogic_vector(to_unsigned((clk_freq / (baud * oversample)) - 1, 9))
    )
    port map(
        clk => clk,
        rst => rst,
        zero_flag => pulse_out
    );
    
end architecture;