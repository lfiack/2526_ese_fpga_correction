library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    generic (
        WIDTH : positive := 8
    );
    port (
        A : in signed(WIDTH-1 downto 0);
        B : in signed(WIDTH-1 downto 0);
        sel : in natural range 0 to 7;
        result : out signed(WIDTH-1 downto 0)
    );
end entity alu;

architecture behavioral of alu is
    
begin
    process(A, B, sel)
        variable mult : signed((2*WIDTH)-1 downto 0);
    begin
        case sel is
            when 0 => 
                result <= A + B;  -- Addition
            when 1 => 
                result <= A - B;  -- Subtraction
            when 2 => 
                mult := A * B;
                result <= mult(WIDTH-1 downto 0);  -- Multiplication
            when 3 => 
                result <= A / B;   -- Division
            when 4 => 
                result <= A and B;  -- Bitwise AND
            when 5 => 
                result <= A or B;    -- Bitwise OR
            when 6 => 
                result <= A xor B;   -- Bitwise XOR
            when 7 => 
                result <= not A;    -- Bitwise NOT
            when others => 
                result <= (others => '0');   -- Default case
        end case;
    end process;

end architecture behavioral;