LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY AbsoluteDifference8Bits IS 
	PORT (
        A : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); 
        B : IN  STD_LOGIC_VECTOR(7 DOWNTO 0); 
    	S : OUT STD_LOGIC_VECTOR(7 DOWNTO 0) 
    );
END AbsoluteDifference8Bits;

ARCHITECTURE structure OF AbsoluteDifference8Bits IS
    signal a_u : unsigned(7 downto 0);
    signal b_u : unsigned(7 downto 0);
    signal diff : signed(8 downto 0);
    signal absu : unsigned(7 downto 0);
BEGIN
    a_u <= unsigned(A);
    b_u <= unsigned(B);
    
    u_diff : entity work.Difference8Bits(arch)
        port map (
            A => a_u,
            B => b_u,
            S => diff
        );
    
    u_abs : entity work.Absolute9Bits(arch)
        port map (
            value => diff,
            absoluteValue => absu,
            overflow => open
        );
    
    S <= std_logic_vector(absu);
END structure;