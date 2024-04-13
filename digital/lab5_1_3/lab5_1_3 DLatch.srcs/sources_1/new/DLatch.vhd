library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DLatch is
    Port ( Enable : in STD_LOGIC;
           D : in STD_LOGIC;
           Q : out STD_LOGIC;
           Qbar : out STD_LOGIC);
end DLatch;

architecture dataflow of DLatch is
    signal Q_i: std_logic;
    signal Qbar_i: std_logic;
    signal S: std_logic;
    signal R: std_logic;
begin
    S <= not D and Enable;
    R <= D and Enable;
    Q_i <= Qbar_i nor R;
    Qbar_i <= Q_i nor S;
    
    Q <= Q_i;
    Qbar <= Qbar_i; 
end dataflow;
