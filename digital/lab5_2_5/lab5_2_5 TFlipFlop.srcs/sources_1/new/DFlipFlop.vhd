library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFlipFlop is
    Port ( clk : in STD_LOGIC;
           D : in STD_LOGIC;
           Q : out STD_LOGIC;
           Qbar : out STD_LOGIC);
end DFlipFlop;

architecture behavior of DFlipFlop is begin 
    process (clk) begin
    if rising_edge(clk) then
        Q <= D;
        Qbar <= not D;
    end if;
end process;  
end behavior;
