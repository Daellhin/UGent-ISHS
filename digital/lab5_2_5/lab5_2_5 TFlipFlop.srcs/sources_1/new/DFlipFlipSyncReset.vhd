library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFlipFlipSyncReset is
    Port ( clk : in STD_LOGIC;
           D : in STD_LOGIC;
           R : in std_logic;
           Q : out STD_LOGIC;
           Qbar : out STD_LOGIC);
end DFlipFlipSyncReset;

architecture Behavioral of DFlipFlipSyncReset is
begin
    process (clk) begin
        if rising_edge(clk) then
            Q <= D and R;
            Qbar <= not (D and R);
        end if;
    end process;   
end Behavioral;
