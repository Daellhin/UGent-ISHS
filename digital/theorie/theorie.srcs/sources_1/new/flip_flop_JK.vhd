library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flip_flop_JK is
    port(
        J,K,CLK: in std_logic;
        Q, Qd: out std_logic
    );
end flip_flop_JK;

architecture Behavioral of flip_flop_JK is

begin
    process(CLK)
        variable a: std_logic := '0';
    begin
        if(rising_edge(CLK)) then
            if(J='1' and K='1') then
                a := not a;
            elsif (j='1') then 
                a:= '1';
            elsif(k='1') then 
                a:= '0';
            end if;
        end if;
        Q <= a;
        Qd <= not a;
    end process;
end Behavioral;


--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.STD_LOGIC_ARITH.ALL;
--use IEEE.STD_LOGIC_UNSIGNED.ALL;

--entity flip_flop_JK is
--	port( J, K, clk, rst : in std_logic;
--		Q, Qbar : out std_logic);
--end flip_flop_JK;

--architecture behavioral of flip_flop_JK is
--begin
--    process(clk, rst)
--        variable qn : std_logic;
--    begin
--    if(rst = '1')then
--        qn := '0';
--    elsif(clk'event and clk = '1')then
--        if(J='0' and K='0')then
--            qn := qn;
--        elsif(J='0' and K='1')then
--            qn := '0';
--        elsif(J='1' and K='0')then
--            qn := '1';
--        elsif(J='1' and K='1')then
--            qn := not qn;
--        else
--            null;
--        end if;
--    else
--        null;
--    end if;
--    Q <= qn;
--    Qbar <= not qn;
    
--    end process;
--end behavioral;