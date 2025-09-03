library IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Difference8Bits IS 
    PORT (
        A: IN  UNSIGNED(7 DOWNTO 0);  
        B: IN  UNSIGNED(7 DOWNTO 0); 
        S: OUT SIGNED(8 DOWNTO 0) 
    );
END Difference8Bits;

ARCHITECTURE arch OF Difference8Bits IS

BEGIN
    S <= signed('0' & std_logic_vector(A)) - signed('0' & std_logic_vector(B));
END arch;
