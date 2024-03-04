library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

Entity calc_even_parity_procedure_tb Is
end calc_even_parity_procedure_tb;

Architecture behavior of calc_even_parity_procedure_tb Is
	Signal count : STD_LOGIC_VECTOR (2 downto 0) := "000";	
	Signal ain : STD_LOGIC_VECTOR (7 downto 0);
	Signal parity : STD_LOGIC;
begin
	DUT: entity work.calc_even_parity_procedure PORT MAP(
        ain, parity
     );
	process
		variable k : integer := 0;
	begin
		ain <= "10101000"; 
        for k in 0 to 4 loop         
        wait for 5 ns;
		  count <= count + "1";
		  ain <= ain + count;	  
        end loop;		 
		wait;
	end process;
end behavior;
