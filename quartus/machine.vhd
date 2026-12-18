library ieee;
use ieee.std_logic_1164.all;

entity machine is
    port (
        clk            : in  std_logic;
        data_in        : in  std_logic;
        reset          : in  std_logic;
        student_id     : out std_logic_vector(3 downto 0);
        current_state0 : out std_logic;
        current_state1 : out std_logic;
        current_state2 : out std_logic;
        current_state3 : out std_logic
    );
end entity;

architecture fsm of machine is

    type state_type is
        (s0, s1, s2, s3, s4, s5, s6, s7, s8);

    signal yfsm : state_type;
    signal state_bits : std_logic_vector(3 downto 0);

begin

    -- State transitions
    process(clk, reset)
    begin
        if reset = '1' then
            yfsm <= s0;

        elsif (clk'EVENT AND clk = '1') then
            if data_in = '1' then
                case yfsm is
                    when s0 => yfsm <= s1;
                    when s1 => yfsm <= s2;
                    when s2 => yfsm <= s3;
                    when s3 => yfsm <= s4;
                    when s4 => yfsm <= s5;
                    when s5 => yfsm <= s6;
                    when s6 => yfsm <= s7;
                    when s7 => yfsm <= s8;
                    when s8 => yfsm <= s0;
                end case;
            end if;
        end if;
    end process;

    -- Moore output logic
    process(yfsm)
    begin
        student_id <= "1110"; -- E default
        state_bits <= "1111"; -- invalid default

        case yfsm is
            when s0 =>
                student_id <= "0101"; -- 5
                state_bits <= "0000";

            when s1 =>
                student_id <= "0000"; -- 0
                state_bits <= "0001";

            when s2 =>
                student_id <= "0001"; -- 1
                state_bits <= "0010";

            when s3 =>
                student_id <= "0011"; -- 3
                state_bits <= "0011";

            when s4 =>
                student_id <= "0100"; -- 4
                state_bits <= "0100";

            when s5 =>
                student_id <= "1001"; -- 9
                state_bits <= "0101";

            when s6 =>
                student_id <= "0000"; -- 0
                state_bits <= "0110";

            when s7 =>
                student_id <= "0100"; -- 4
                state_bits <= "0111";

            when s8 =>
                student_id <= "1000"; -- 8
                state_bits <= "1000";
        end case;
    end process;

    -- Separate current state into four individual outputs
    current_state0 <= state_bits(0);
    current_state1 <= state_bits(1);
    current_state2 <= state_bits(2);
    current_state3 <= state_bits(3);

end architecture;