library IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY Absolute9Bits IS 
    Port (
        value:         IN  SIGNED(8 DOWNTO 0); 
        absoluteValue: OUT UNSIGNED(7 DOWNTO 0); 
        overflow:      OUT STD_LOGIC 
    );
END Absolute9Bits;

ARCHITECTURE arch OF Absolute9Bits IS
   
BEGIN
    process(value)
        variable v_int : integer range -256 to 255;
    begin
        v_int := to_integer(value);
        
        if v_int = -256 then
            overflow <= '1';
            absoluteValue <= (others => '0');
        else
            overflow <= '0';
            if v_int < 0 then
                absoluteValue <= to_unsigned(-v_int, 8);
            else
                absoluteValue <= to_unsigned(v_int, 8);
            end if;
        end if;
    end process;
END arch;