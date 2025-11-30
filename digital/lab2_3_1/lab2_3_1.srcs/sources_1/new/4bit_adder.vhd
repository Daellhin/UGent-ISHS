library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bit_adder is 
    Port ( 
        a : in STD_LOGIC_VECTOR (3 downto 0);
        b : in STD_LOGIC_VECTOR (3 downto 0);
        cin : in STD_LOGIC;
        s : out STD_LOGIC_VECTOR (3 downto 0);
        cout : out STD_LOGIC
    );
end bit_adder;

architecture Behavioral of bit_adder is
    component fulladder_dataflow Port ( 
            a : in STD_LOGIC;
            b : in STD_LOGIC;
            cin : in STD_LOGIC;
            cout : out STD_LOGIC;
            s : out STD_LOGIC);
    end component;
    signal carries: std_logic_vector (4 downto 0);
    
begin
    carries(0) <= cin;
    g: for i in 0 to 3 generate
        fulladderX: fulladder_dataflow port map(
            a => a(i),
            b => b(i),
            cin => carries(i),
            cout => carries(i+1),
            s => s(i)
        );
    end generate g;
    cout <= carries(4);
end Behavioral;
