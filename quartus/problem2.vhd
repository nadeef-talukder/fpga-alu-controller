LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY problem2 IS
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

        Neg   : OUT STD_LOGIC;
        R1    : OUT UNSIGNED(3 DOWNTO 0);
        R2    : OUT UNSIGNED(3 DOWNTO 0)
    );
END problem2;

ARCHITECTURE calculation2 OF problem2 IS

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
                    -- Function 1: Shift A right by 2
                    -- Fill incoming bits with 1
                    Result <= "11" & Reg1(7 DOWNTO 2);
                    Neg <= '0';

                WHEN "0000000000000010" =>
                    -- Function 2: A - B + 4
                    IF Reg1 >= Reg2 THEN
                        Result <= Reg1 - Reg2 + 4;
                        Neg <= '0';

                    ELSIF (Reg2 - Reg1) > 4 THEN
                        Result <= Reg2 - Reg1 - 4;
                        Neg <= '1';

                    ELSE
                        Result <= 4 - (Reg2 - Reg1);
                        Neg <= '0';

                    END IF;

                WHEN "0000000000000100" =>
                    -- Function 3: Maximum of A and B
                    IF Reg1 >= Reg2 THEN
                        Result <= Reg1;
                    ELSE
                        Result <= Reg2;
                    END IF;
                    Neg <= '0';

                WHEN "0000000000001000" =>
                    -- Function 4: Replace upper 4 bits of A
                    -- with lower 4 bits of B
                    Result <= Reg2(3 DOWNTO 0) &
                              Reg1(3 DOWNTO 0);
                    Neg <= '0';

                WHEN "0000000000010000" =>
                    -- Function 5: Increment A by 1
                    Result <= Reg1 + 1;
                    Neg <= '0';

                WHEN "0000000000100000" =>
                    -- Function 6: AND A and B
                    Result <= Reg1 AND Reg2;
                    Neg <= '0';

                WHEN "0000000001000000" =>
                    -- Function 7: Invert upper 4 bits of A
                    Result <= (NOT Reg1(7 DOWNTO 4)) &
                               Reg1(3 DOWNTO 0);
                    Neg <= '0';

                WHEN "0000000010000000" =>
                    -- Function 8: Rotate B left by 3 bits
                    Result <= Reg2(4 DOWNTO 0) &
                              Reg2(7 DOWNTO 5);
                    Neg <= '0';

                WHEN "0000000100000000" =>
                    -- Function 9: Null output
                   

                WHEN OTHERS =>
                    -- Do nothing
                   

            END CASE;
        END IF;
    END PROCESS;

    -- Lower 4 bits of the result
    R1 <= Result(3 DOWNTO 0);

    -- Upper 4 bits of the result
    R2 <= Result(7 DOWNTO 4);

END calculation2;