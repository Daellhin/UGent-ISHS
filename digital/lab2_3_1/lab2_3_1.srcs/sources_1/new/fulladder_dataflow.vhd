library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fulladder_dataflow is 
    Port ( 
        a : in STD_LOGIC;
        b : in STD_LOGIC;
        cin : in STD_LOGIC;
        cout : out STD_LOGIC;
        s : out STD_LOGIC
    );
end fulladder_dataflow;

architecture Behavioral of fulladder_dataflow is

signal p : STD_LOGIC;
signal g : STD_LOGIC;

begin
    p <= a xor b;
    g <= a and b;
    s <= p xor cin;
    cout <= (cin and p) or g;
end Behavioral;
