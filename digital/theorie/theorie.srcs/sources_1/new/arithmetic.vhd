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
    
    signal unsigned_a: unsigned;
    signal unsigned_b: unsigned;
    signal unsigned_c: unsigned;
    signal unsigned_d: unsigned;
    signal unsigned_e: unsigned;
    signal unsigned_f: unsigned;
    signal unsigned_g: unsigned;
    signal unsigned_h: unsigned;
begin
    integer_a <= 2+2;
    integer_b <= 2-2;
    integer_c <= 2*2;
    integer_d <= 2/2;
    integer_e <= 2**2;
    integer_f <= 15 mod 4;
    integer_g <= 15 rem 4;
    integer_h <= abs(-2);
    
    unsigned_a <= "10"+"10";
    unsigned_b <= "10"-"10";
    unsigned_c <= "10"*"10";
    unsigned_d <= "10"/"10";
    unsigned_e <= power("01", 1);
    unsigned_f <= "1111" mod "100";
    unsigned_g <= "1111" rem "100";
end Behavioral;
