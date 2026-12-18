LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY dec2to4 IS
	PORT (w0, w1 : IN STD_LOGIC;
			En : IN STD_LOGIC;
			y0, y1, y2, y3 : OUT STD_LOGIC);
END dec2to4;

ARCHITECTURE Behavior OF dec2to4 IS
    SIGNAL Enw : STD_LOGIC_VECTOR(2 DOWNTO 0);
BEGIN
    Enw <= En & w0 & w1;

    WITH Enw SELECT
        y0 <= '1' WHEN "100",
              '0' WHEN OTHERS;

    WITH Enw SELECT
        y1 <= '1' WHEN "101",
              '0' WHEN OTHERS;

    WITH Enw SELECT
        y2 <= '1' WHEN "110",
              '0' WHEN OTHERS;

    WITH Enw SELECT
        y3 <= '1' WHEN "111",
              '0' WHEN OTHERS;

END Behavior;