library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Arithmetic_Shift_Right_Vector is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        A     : in  STD_LOGIC_VECTOR (14 downto 0); -- Entrada de 14 bits (A)
        B     : in  STD_LOGIC_VECTOR (14 downto 0); -- Vector de desplazamiento (B)
        C     : out STD_LOGIC_VECTOR (14 downto 0);  -- Salida de 14 bits (C)
        Zero_Flag : out STD_LOGIC; -- Banderas
        Sign_Flag : out STD_LOGIC;
        Carry_Flag : out STD_LOGIC;
        Overflow_Flag : out STD_LOGIC
    );
end Arithmetic_Shift_Right_Vector;

architecture Behavioral of Arithmetic_Shift_Right_Vector is

	signal temp_Carry : STD_LOGIC;
    
begin
    process(A, B, reset)
	
	variable temp_A : STD_LOGIC_VECTOR(14 downto 0);
	
    begin
	
		temp_A := A;
	
        if reset = '1' then
            C <= (others => '0'); -- Resetea la salida a cero
            Sign_Flag <= '0';  -- Resetea la bandera de signo
            Zero_Flag <= '1';  -- Resetea la bandera de cero
            Carry_Flag <= '0';  -- Resetea la bandera de acarreo
            Overflow_Flag <= '0';  -- Resetea la bandera de desbordamiento
        else
            
            -- Desplaza los bits de A seg n el vector B
            for i in 0 to 14 loop
                if B(i) = '1' then
					Carry_Flag <= temp_A(0);  -- Calcula la bandera de acarreo
					temp_Carry <= temp_A(0);  -- Auxiliar para Overflow
                    temp_A := '1' & temp_A(14 downto 1); -- Desplaza a la derecha con signo
				end if;
            end loop;
				
			-- Calcula la bandera de desbordamiento
            if (temp_A(14) xor temp_Carry) = '1' then
                Overflow_Flag <= '1';
            else
				Overflow_Flag <= '0';
            end if;
			
			-- Asigna la bandera de Acarreo
			Carry_Flag <= temp_Carry;

            -- Calcula la bandera de cero
            Zero_Flag <= temp_A(0) nor (temp_A(1) nor (temp_A(2) nor (temp_A(3) nor (temp_A(4) nor (temp_A(5) nor (temp_A(6) nor (temp_A(7) nor (temp_A(8) nor (temp_A(9) nor (temp_A(10) nor (temp_A(11) nor (temp_A(12) nor (temp_A(13) nor temp_A(14))))))))))))));

            -- Calcula la bandera de signo
            Sign_Flag <= temp_A(14);

            C <= temp_A;
			
        end if;
    end process;
end Behavioral;