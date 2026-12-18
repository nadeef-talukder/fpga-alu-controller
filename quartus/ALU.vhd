LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU IS
    PORT (
        Clock : IN STD_LOGIC;
        A, B  : IN UNSIGNED(7 DOWNTO 0);
        OP0   : IN STD_LOGIC;
        OP1   : IN STD_LOGIC;
        OP2   : IN STD_LOGIC;
        OP3   : IN STD_LOGIC;
        OP4   : IN STD_LOGIC;
        OP5   : IN STD_LOGIC;
        OP6   : IN STD_LOGIC;
        OP7   : IN STD_LOGIC;
        OP8   : IN STD_LOGIC;
        OP9   : IN STD_LOGIC;
        OP10  : IN STD_LOGIC;
        OP11  : IN STD_LOGIC;
        OP12  : IN STD_LOGIC;
        OP13  : IN STD_LOGIC;
        OP14  : IN STD_LOGIC;
        OP15  : IN STD_LOGIC;
		  student_id : IN UNSIGNED(3 DOWNTO 0);

        Neg   : OUT STD_LOGIC;
        R1    : OUT UNSIGNED(3 DOWNTO 0);
        R2    : OUT UNSIGNED(3 DOWNTO 0)
    );
END ALU;

ARCHITECTURE calculation OF ALU IS

    SIGNAL Reg1, Reg2, Result : UNSIGNED(7 DOWNTO 0)
        := (OTHERS => '0');

    SIGNAL OP : STD_LOGIC_VECTOR(15 DOWNTO 0);

BEGIN

    Reg1 <= A;
    Reg2 <= B;

    OP <= OP15 & OP14 & OP13 & OP12 &
          OP11 & OP10 & OP9  & OP8  &
          OP7  & OP6  & OP5  & OP4  &
          OP3  & OP2  & OP1  & OP0;

    PROCESS(Clock)
    BEGIN
        IF rising_edge(Clock) THEN

            CASE OP IS

                WHEN "0000000000000001" =>
                    -- Function 1: Addition
                    Result <= Reg1 + Reg2;
                    Neg <= '0';

                WHEN "0000000000000010" =>
                    -- Function 2: Subtraction
                    IF Reg1 >= Reg2 THEN
                        Result <= Reg1 - Reg2;
                        Neg <= '0';
                    ELSE
                        Result <= Reg2 - Reg1;
                        Neg <= '1';
                    END IF;

                WHEN "0000000000000100" =>
                    -- Function 3: Inverse of A
                    Result <= NOT Reg1;
                    Neg <= '0';

                WHEN "0000000000001000" =>
                    -- Function 4: NAND
                    Result <= Reg1 NAND Reg2;
                    Neg <= '0';

                WHEN "0000000000010000" =>
                    -- Function 5: NOR
                    Result <= Reg1 NOR Reg2;
                    Neg <= '0';

                WHEN "0000000000100000" =>
                    -- Function 6: AND
                    Result <= Reg1 AND Reg2;
                    Neg <= '0';

                WHEN "0000000001000000" =>
                    -- Function 7: XOR
                    Result <= Reg1 XOR Reg2;
                    Neg <= '0';

                WHEN "0000000010000000" =>
                    -- Function 8: OR
                    Result <= Reg1 OR Reg2;
                    Neg <= '0';

                WHEN "0000000100000000" =>
                    -- Function 9: XNOR
                    Result <= Reg1 XNOR Reg2;
                    Neg <= '0';

                WHEN OTHERS =>
                    -- Do nothing
                    NULL;

            END CASE;
        END IF;
    END PROCESS;

    -- Lower 4 bits of the result
    R1 <= Result(3 DOWNTO 0);

    -- Upper 4 bits of the result
    R2 <= Result(7 DOWNTO 4);

END calculation;