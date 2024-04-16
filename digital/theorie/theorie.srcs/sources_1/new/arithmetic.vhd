library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity arithmetic is
--  Port ( );
end arithmetic;

architecture Behavioral of arithmetic is
    signal integer_a: integer;
    signal integer_b: integer;
    signal integer_c: integer;
    signal integer_d: integer;
    signal integer_e: integer;
    signal integer_f: integer;
    signal integer_g: integer;
    signal integer_h: integer;
    
    signal unsigned_a: unsigned(3 downto 0);
    signal unsigned_b: unsigned(3 downto 0);
    signal unsigned_c: unsigned(3 downto 0);
    signal unsigned_d: unsigned(3 downto 0);
    --signal unsigned_e: unsigned(3 downto 0);
    signal unsigned_f: unsigned(3 downto 0);
    signal unsigned_g: unsigned(3 downto 0);
    signal unsigned_h: unsigned(3 downto 0);
    
    signal a: signed(3 downto 0) := "1110";
begin
    integer_a <= 2+2;
    integer_b <= 2-2;
    integer_c <= 2*2;
    integer_d <= 2/2;
    integer_e <= 2**2;
    integer_f <= 15 mod 4;
    integer_g <= 15 rem 4;
    integer_h <= abs(-2);
    
    unsigned_a <= "0010"+"0010";
    unsigned_b <= "0010"-"0010";
    unsigned_c <= "10"*"10";
    unsigned_d <= "0010"/"0010";
    unsigned_f <= "1111" mod "0100";
    unsigned_g <= "1111" rem "0100";
    
end Behavioral;
