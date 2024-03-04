library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

Entity calc_ones_function_tb Is
end calc_ones_function_tb;

Architecture behavior of calc_ones_function_tb Is	
	Signal count : STD_LOGIC_VECTOR (2 downto 0) := "000";	
	Signal ain : STD_LOGIC_VECTOR (7 downto 0);
	Signal number_of_ones : STD_LOGIC_VECTOR (2 downto 0);
begin
	DUT: entity work.calc_ones_function PORT MAP (
	   ain,number_of_ones
	);
	process
		variable k : integer := 0;
	begin
		ain <= "01001010";
		wait for 5 ns;	
        for k in 0 to 4 loop         
		  wait for 5 ns;
		  count <= count + "1";
		  ain <= ain + count;
        end loop;		 		
		wait;
	end process;
end behavior;
