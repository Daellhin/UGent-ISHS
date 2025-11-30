library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder_8_to_3 is
    Port ( v : in STD_LOGIC_VECTOR (7 downto 0);
           en_in_n : in STD_LOGIC;
           y : out STD_LOGIC_VECTOR (2 downto 0);
           en_out : out STD_LOGIC;
           gs : out STD_LOGIC);
end priority_encoder_8_to_3;

architecture Behavioral of priority_encoder_8_to_3 is

begin

    -- en_in_n = 1 -- alles 1
    -- en_in_n = 0 en rest allemaal 1 -- alles 1 behalve en_out
    -- rest -- gs altijd 0
         -- en_out altijd 1
         -- a0 & a1 & a2 -> binaire getallen (aantal 1 tellen)
         
    priority : process(v,en_in_n)     -- niet vergeten !! en zonder out
    begin
    if (en_in_n = '1') then -- '' belangrijk
        en_out <= '1';
        gs <= '1';

        for i in 0 to 2 loop
            y(i) <= '1';
        end loop;

    elsif (v(7) = '0') then
        en_out <= '1';
        gs <= '0';

        for i in 0 to 2 loop
            y(i) <= '0';
        end loop;  

    elsif (v(6) = '0') then
        en_out <= '1';
        gs <= '0';
        y(2) <= '0';
        y(1) <= '0';
        y(0) <= '1';
            
    elsif (v(5) = '0') then
        en_out <= '1';
        gs <= '0';
        y(2) <= '0';
        y(1) <= '1';
        y(0) <= '0';
            
    elsif (v(4) = '0') then
        en_out <= '1';
        gs <= '0';
        y(2) <= '0';
        y(1) <= '1';
        y(0) <= '1';
    
    elsif (v(3) = '0') then
        en_out <= '1';
        gs <= '0';
        y(2) <= '1';
        y(1) <= '0';
        y(0) <= '0';
    
    elsif (v(2) = '0') then
        en_out <= '1';
        gs <= '0';
        y(2) <= '1';
        y(1) <= '0';
        y(0) <= '1';
    
    elsif (v(1) = '0') then
        en_out <= '1';
        gs <= '0';
        y(2) <= '1';
        y(1) <= '1';
        y(0) <= '0';
    
    elsif (v(0) = '0') then
        en_out <= '1';
        gs <= '0';
        
        for i in 0 to 2 loop
            y(i) <= '1';
        end loop; 
        
    else 
        en_out <= '0';
        gs <= '1';

        for i in 0 to 2 loop
            y(i) <= '1';
        end loop;
       
    end if;
    end process priority ;
end Behavioral;