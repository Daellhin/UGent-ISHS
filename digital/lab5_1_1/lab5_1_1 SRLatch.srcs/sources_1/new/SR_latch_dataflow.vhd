library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SR_latch_dataflow is
    Port ( S : in STD_LOGIC;
           R : in STD_LOGIC;
           Q : out STD_LOGIC;
           Qbar: out STD_LOGIC
          );
end SR_latch_dataflow;

architecture SR_latch of SR_latch_dataflow is
    signal Q_i: std_logic;
    signal Qbar_i: std_logic;
begin
    Q_i <= Qbar_i nor R; 
    Qbar_i <= Q_i nor S;
    
    Q <= Q_i;
    Qbar <= Qbar_i;
end SR_latch;
