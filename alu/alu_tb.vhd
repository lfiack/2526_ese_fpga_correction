library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu_tb is
end entity alu_tb;

architecture tb of alu_tb is
    constant WIDTH : positive := 8;

    signal tb_A : signed(WIDTH-1 downto 0);
    signal tb_B : signed(WIDTH-1 downto 0);
    signal tb_sel : natural range 0 to 7;
    signal tb_result : signed(WIDTH-1 downto 0);

begin
    uut: entity work.alu
        generic map (
            WIDTH => WIDTH
        )
        port map (
            A => tb_A,
            B => tb_B,
            sel => tb_sel,
            result => tb_result
        );

    process
    begin
        -- Test Addition
        tb_A <= to_signed(15, WIDTH);
        tb_B <= to_signed(10, WIDTH);
        tb_sel <= 0;
        wait for 10 ns;

        -- Test Subtraction
        tb_A <= to_signed(20, WIDTH);
        tb_B <= to_signed(5, WIDTH);
        tb_sel <= 1;
        wait for 10 ns;

        -- Test Multiplication
        tb_A <= to_signed(3, WIDTH);
        tb_B <= to_signed(4, WIDTH);
        tb_sel <= 2;
        wait for 10 ns;

        -- Test Division
        tb_A <= to_signed(20, WIDTH);
        tb_B <= to_signed(4, WIDTH);
        tb_sel <= 3;
        wait for 10 ns;

        wait;
    end process;
end architecture tb;