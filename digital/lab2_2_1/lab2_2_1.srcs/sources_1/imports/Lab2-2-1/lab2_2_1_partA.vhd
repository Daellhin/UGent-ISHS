----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/12/2021 02:33:18 PM
-- Design Name: 
-- Module Name: lab2_2_1_partA - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity lab2_2_1_partA is
    Port ( v : in STD_LOGIC_VECTOR (3 downto 0);
           z : out STD_LOGIC;
           m : out STD_LOGIC_VECTOR (3 downto 0));
end lab2_2_1_partA;

architecture Behavioral of lab2_2_1_partA is

component comparator_dataflow is
port (
		v : in STD_LOGIC_VECTOR(3 downto 0);
		z : out STD_LOGIC
	);
end component;

component lab2_circuitA_dataflow is
port(
		v_in  : in STD_LOGIC_VECTOR (2 downto 0);
		v_out : out STD_LOGIC_VECTOR (2 downto 0)
	);
end component;

component mux_2_to_1_behavior is
port(
		x  : in STD_LOGIC;
		y  : in STD_LOGIC;
		s  : in STD_LOGIC;		
		m  : out STD_LOGIC
	);
end component;

signal z_int: STD_LOGIC;
signal alfa: STD_LOGIC_VECTOR(2 downto 0); 

begin

comparator : comparator_dataflow 
port map (
v => v,
z => z_int
); 

circuitA : lab2_circuitA_dataflow
port map (
v_in => v(2 downto 0),
v_out => alfa
);

mux1: mux_2_to_1_behavior
port map (
x => v(0),
y => alfa(0),
s => z_int,
m => m(0)
);

mux2: mux_2_to_1_behavior
port map (
x => v(1),
y => alfa(1),
s => z_int,
m => m(1)
);

mux3: mux_2_to_1_behavior
port map (
x => v(2),
y => alfa(2),
s => z_int,
m => m(2)
);

mux4: mux_2_to_1_behavior
port map (
x => v(3),
y => '0',
s => z_int,
m => m(3)
);

z <= z_int;

end Behavioral;
