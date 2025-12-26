library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity find_errors is
    port(
        clk   : in std_logic;
        rst   : in std_logic;
        a     : in bit_vector(0 to 3);
        c     : in bit_vector(5 downto 0);
        b     : out std_logic_vector(3 downto 0)
    );
end find_errors;

architecture fsm of find_errors is

    -- State declaration
    type state_type is (IDLE, PASS);
    signal present_state, next_state : state_type;

begin

    ----------------------------------------------------------------
    -- 1. State Register (Sequential Process)
    ----------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            present_state <= IDLE;
        elsif rising_edge(clk) then
            present_state <= next_state;
        end if;
    end process;

    ----------------------------------------------------------------
    -- 2. Next State Logic (Combinational)
    ----------------------------------------------------------------
    process(present_state, c)
    begin
        case present_state is
            when IDLE =>
                if c = "111111" then
                    next_state <= PASS;
                else
                    next_state <= IDLE;
                end if;

            when PASS =>
                if c = "111111" then
                    next_state <= PASS;
                else
                    next_state <= IDLE;
                end if;
        end case;
    end process;

    ----------------------------------------------------------------
    -- 3. Output Logic (Moore FSM)
    ----------------------------------------------------------------
    process(present_state, a)
    begin
        case present_state is
            when IDLE =>
                b <= "0101";

            when PASS =>
                b <= to_stdlogicvector(a);
        end case;
    end process;

end fsm;



    