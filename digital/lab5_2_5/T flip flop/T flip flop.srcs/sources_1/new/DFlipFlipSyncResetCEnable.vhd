library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFlipFlipSyncResetCEnable is
    Port ( clk : in STD_LOGIC;
           CE: in STD_LOGIC;
           D : in STD_LOGIC;
           R : in std_logic;
           Q : out STD_LOGIC;
           Qbar : out STD_LOGIC);
end DFlipFlipSyncResetCEnable;

architecture Behavioral of DFlipFlipSyncResetCEnable is
begin
    process (clk) begin
        if rising_edge(clk) then
            if (R = '1') then
                Q <= '0';
            elsif (CE = '1') then
                Q <= D;
            end if;
        end if;
    end process;
end Behavioral;
