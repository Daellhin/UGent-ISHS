library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity specific_counts_counter is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           count : out STD_LOGIC_VECTOR (2 downto 0));
end specific_counts_counter;

architecture Behavioral of specific_counts_counter is

TYPE rom IS array (0 to 5) of std_logic_vector (2 downto 0);

constant transistions : rom := (
    0 => "000",
    1 => "001",
    2 => "011",
    3 => "101",
    4 => "111",
    5 => "010"
);

type state_type is (S0, S1, S2, S3, S4, S5);
signal state, next_state : state_type;

BEGIN
    -- updates the state of the machine on each rising edge of the clock
    SYNC_PROC : PROCESS (clk)
    BEGIN
        IF rising_edge(clk) THEN
            IF (reset = '1') THEN
                state <= S0;
            ELSE
                state <= next_state;
            END IF;
        END IF;
    END PROCESS;

    -- determine the next_state based on the current state and input ain
    NEXT_STATE_DECODE : PROCESS (state)
    BEGIN
        next_state <= S0;
            CASE (state) IS
                WHEN S0 =>
                    next_state <= S1;
                WHEN S1 =>
                    next_state <= S2;
                WHEN S2 =>
                    next_state <= S3;
                WHEN S3 =>
                    next_state <= S4;
                WHEN S4 =>
                    next_state <= S5;
                WHEN S5 =>
                    next_state <= S0;
            END CASE;
    END PROCESS;

    -- assigning binary values
    OUTPUT_LED : PROCESS (state)
    BEGIN
        CASE state IS
            WHEN S0 =>
                count <= transistions(0);
            WHEN S1 =>
                count <= transistions(1);
            WHEN S2 =>
                count <= transistions(2);
            WHEN S3 =>
                count <= transistions(3);
            WHEN S4 =>
                count <= transistions(4);
            WHEN S5 =>
                count <= transistions(5);
        END CASE;
    END PROCESS;

end Behavioral;
