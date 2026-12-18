LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY problem3 IS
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
        Result     : OUT STD_LOGIC
    );
END problem3;

ARCHITECTURE calculation3 OF problem3 IS

BEGIN

    PROCESS(Clock)
    BEGIN
        IF rising_edge(Clock) THEN

            IF student_id(0) = '0' THEN
                Result <= '0'; -- Even: display n
            ELSE
                Result <= '1'; -- Odd: display y
            END IF;

        END IF;
    END PROCESS;

END calculation3;