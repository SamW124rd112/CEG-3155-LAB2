LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_oneBitAddSubUnit IS
END tb_oneBitAddSubUnit;

ARCHITECTURE behavior OF tb_oneBitAddSubUnit IS
    SIGNAL i_Ai, i_Bi, i_OpFlag, i_CarryIn : STD_LOGIC := '0';
    SIGNAL o_Sum, o_CarryOut : STD_LOGIC;

    COMPONENT oneBitAddSubUnit IS
        PORT(
            i_Ai, i_Bi     : IN  STD_LOGIC;
            i_OpFlag       : IN  STD_LOGIC;
            i_CarryIn      : IN  STD_LOGIC;
            o_Sum, o_CarryOut : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN
    uut: oneBitAddSubUnit PORT MAP(
        i_Ai => i_Ai,
        i_Bi => i_Bi,
        i_OpFlag => i_OpFlag,
        i_CarryIn => i_CarryIn,
        o_Sum => o_Sum,
        o_CarryOut => o_CarryOut
    );

    stim_proc: PROCESS
    BEGIN
        -- Test addition (i_OpFlag = '0')
        i_OpFlag <= '0';
        i_CarryIn <= '0';

        i_Ai <= '0'; i_Bi <= '0'; WAIT FOR 10 ns;
        i_Ai <= '0'; i_Bi <= '1'; WAIT FOR 10 ns;
        i_Ai <= '1'; i_Bi <= '0'; WAIT FOR 10 ns;
        i_Ai <= '1'; i_Bi <= '1'; WAIT FOR 10 ns;

        -- Test subtraction (i_OpFlag = '1')
        i_OpFlag <= '1';
        i_CarryIn <= '1';

        i_Ai <= '0'; i_Bi <= '0'; WAIT FOR 10 ns;
        i_Ai <= '0'; i_Bi <= '1'; WAIT FOR 10 ns;
        i_Ai <= '1'; i_Bi <= '0'; WAIT FOR 10 ns;
        i_Ai <= '1'; i_Bi <= '1'; WAIT FOR 10 ns;

        WAIT;
    END PROCESS;
END behavior;

