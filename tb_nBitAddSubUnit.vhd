LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_nBitAddSubUnit IS
END tb_nBitAddSubUnit;

ARCHITECTURE behavior OF tb_nBitAddSubUnit IS
    CONSTANT n : INTEGER := 4;  -- width of adder/subtractor
    SIGNAL i_A, i_Bi : STD_LOGIC_VECTOR(n-1 downto 0) := (others => '0');
    SIGNAL i_OpFlag : STD_LOGIC := '0';
    SIGNAL o_CarryOut : STD_LOGIC;
    SIGNAL o_Sum : STD_LOGIC_VECTOR(n-1 downto 0);

    COMPONENT nBitAddSubUnit IS
        GENERIC (n : INTEGER := 4);
        PORT(
            i_A, i_Bi : IN STD_LOGIC_VECTOR(n-1 downto 0);
            i_OpFlag : IN STD_LOGIC;
            o_CarryOut : OUT STD_LOGIC;
            o_Sum : OUT STD_LOGIC_VECTOR(n-1 downto 0)
        );
    END COMPONENT;

BEGIN
    uut: nBitAddSubUnit
        GENERIC MAP (n => n)
        PORT MAP (
            i_A => i_A,
            i_Bi => i_Bi,
            i_OpFlag => i_OpFlag,
            o_CarryOut => o_CarryOut,
            o_Sum => o_Sum
        );

    stim_proc: PROCESS
    BEGIN
        -- Test addition: OpFlag = '0'
        i_OpFlag <= '0';
        i_A <= "0011";  -- 3 decimal
        i_Bi <= "0100"; -- 5 decimal
        WAIT FOR 20 ns;

        i_A <= "0011";  -- 15 decimal
        i_Bi <= "0001"; -- 1 decimal
        WAIT FOR 20 ns;

        -- Test subtraction: OpFlag = '1'
        i_OpFlag <= '1';
        i_A <= "0100";  -- 8 decimal
        i_Bi <= "0011"; -- 3 decimal
        WAIT FOR 20 ns;

        i_A <= "0110";  -- 6 decimal
        i_Bi <= "0101"; -- 5 decimal
        WAIT FOR 20 ns;

        WAIT;
    END PROCESS;
END behavior;

