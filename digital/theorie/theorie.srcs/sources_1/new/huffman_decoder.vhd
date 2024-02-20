library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity huffman_decoder is
    Port ( 
        bitstream : in std_logic;
        start : in std_logic;
        RESET : in std_logic;
        CLOCK : in std_logic;
        decodedbits : out std_logic_vector(2 downto 0);
        decoded : out std_logic
    );
end huffman_decoder;

architecture Behavioral of huffman_decoder is
    type statetype is (root,rec0,rec00,rec1,rec11,rec111,rec1110);
    type statetable_type is array(statetype) of statetype;
    type decodtable_type is array(statetype) of std_logic;
    type outputable_type is array(statetype) of std_logic_vector (2 downto 0);
    
    --                                       (root,rec0 ,rec00,rec1,rec11,rec111 ,rec1110);
    constant statetable0: statetable_type := (rec0,rec00,root ,root,root ,rec1110,root   );
    constant statedecod0: decodtable_type := ('0',   '0',     '1',    '1',   '1',     '0',         '1' );
    constant outputable0: outputable_type := ("000","000","000","011","100","000","101");
    --                                       (root,rec0,rec00,rec1,rec11,rec111,rec1110);
    constant statetable1: statetable_type := (rec1,root,root, rec11,rec111,root,root );
    constant statedecod1: decodtable_type := ('0',  '1',  '1',    '0',     '0',       '1',       '1' );
    constant outputable1: outputable_type := ("000","010","001","000","000","111",  "110" );
    
    signal state, newstate: statetype;
    signal startrunning, running: std_logic;
begin
    startrunning <= running or start;
    
    -- FIRST FSM
--    process (CLOCK, RESET)
--    begin
--        if (RESET = '1') then
--            running <= '0';
--        elsif (rising_edge(clock)) then
--            running <= startrunning;
--        end if;
--    end process;
    
    -- SECOND FSM
    SYNC_PROC: process (CLOCK, RESET)
    begin   
        if (RESET = '1') then
            running <= '0';
        elsif (rising_edge(clock)) then
            running <= startrunning;
            state <= newstate;
        end if;
    end process;
    
    nextstate: process(state,bitstream,running)
    begin
        if (running = '1') then
            if bitstream = '0' then
                newstate <= statetable0(state);
                decoded <= statedecod0(state);
                decodedbits <= outputable0(state);
            else
                newstate <= statetable1(state);
                decoded <= statedecod1(state);
                decodedbits <= outputable1(state);
            end if;
        else
            state <= root;
            newstate <= root;
            decoded <= '0';
            decodedbits <= "000";
        end if;
    end process nextstate;
end Behavioral;
