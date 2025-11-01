library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Logic_Shift_Left_Vector is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        A     : in  STD_LOGIC_VECTOR (14 downto 0); -- Entrada de 15 bits (A)
        B     : in  STD_LOGIC_VECTOR (14 downto 0); -- Vector de desplazamiento (B)
        C     : out STD_LOGIC_VECTOR (14 downto 0);  -- Salida de 15 bits (C)
		  Zero_Flag : out STD_LOGIC; -- Banderas
        Sign_Flag : out STD_LOGIC;
        Carry_Flag : out STD_LOGIC;
        Overflow_Flag : out STD_LOGIC
    );
end Logic_Shift_Left_Vector;

architecture Behavioral of Logic_Shift_Left_Vector is
	signal temp_A : STD_LOGIC_VECTOR(14 downto 0);
    signal temp_Sign : STD_LOGIC;
    signal temp_Zero : STD_LOGIC;
    signal temp_Carry : STD_LOGIC;
    signal temp_Overflow : STD_LOGIC;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            C <= (others => '0'); -- Resetea la salida a cero
			temp_Sign <= '0';  -- Resetea la bandera de signo
            temp_Zero <= '1';  -- Resetea la bandera de cero
            temp_Carry <= '0';  -- Resetea la bandera de acarreo
            temp_Overflow <= '0';  -- Resetea la bandera de desbordamiento
        elsif rising_edge(clk) then
            temp_A <= A;

            -- Desplaza los bits de A seg n el vector B
            for i in 0 to 14 loop
                if B(i) = '1' then
					temp_Carry <= temp_A(0);
                    temp_A <= temp_A(13 downto 0) & '0'; -- Desplaza a la izquierda
					
					--Calcula la bandera de desbordamiento
					if (temp_A(14) xor temp_Carry) = '1' then
						temp_Overflow <= '1';
					else
						temp_Overflow <= '0';
					end if;
                end if;
            end loop;
			
			--Calcula la bandera de cero
			temp_Zero <= temp_A(0) and temp_A(1) and temp_A(2) and temp_A(3) and temp_A(4) and temp_A(5) and temp_A(6) and temp_A(7) and temp_A(8) and temp_A(9) and temp_A(10) and temp_A(11) and temp_A(12) and temp_A(13) and temp_A(14);
			
			--Calcula la bandera de signo
			temp_Sign <= temp_A(14);
			
			--Actualiza las banderas de Salida
			Sign_Flag <= temp_Sign;
            Zero_Flag <= temp_Zero;
            Carry_Flag <= temp_Carry;
            Overflow_Flag <= temp_Overflow;

            C <= temp_A;
        end if;
    end process;
end Behavioral;