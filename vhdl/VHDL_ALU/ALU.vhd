LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU IS
    PORT(
        Op_code : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
        A, B    : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        Y       : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END ALU;

ARCHITECTURE Behavioral OF ALU IS
BEGIN
    PROCESS(Op_code, A, B)
    BEGIN
        CASE Op_code IS
            WHEN "000" =>
                Y <= A; -- Pass A
            WHEN "001" =>
                Y <= std_logic_vector(unsigned(A) + unsigned(B)); -- Add
            WHEN "010" =>
                Y <= std_logic_vector(unsigned(A) - unsigned(B)); -- Subtract
            WHEN "011" =>
                Y <= A AND B; -- Bitwise AND
            WHEN "100" =>
                Y <= A OR B; -- Bitwise OR
            WHEN "101" =>
                Y <= std_logic_vector(unsigned(A) + 1); -- Increment A
            WHEN "110" =>
                Y <= std_logic_vector(unsigned(A) - 1); -- Decrement A
            WHEN "111" =>
                Y <= B; -- Pass B
            WHEN OTHERS =>
                Y <= (OTHERS => '0'); -- Default case
        END CASE;
    END PROCESS;
END Behavioral;

