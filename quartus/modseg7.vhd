
LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY modseg7 IS
PORT (
    data_in : IN STD_LOGIC;
   
    leds : OUT STD_LOGIC_VECTOR(0 TO 6)
);
END modseg7;

ARCHITECTURE Behavior3 OF modseg7 IS
BEGIN

PROCESS (data_in)
BEGIN

    IF data_in = '1' THEN
        leds <= "1000100";  --display 'y'
    ELSE
        leds <= "1101010";  --'display 'n'
    END IF;

END PROCESS;

END Behavior3;
