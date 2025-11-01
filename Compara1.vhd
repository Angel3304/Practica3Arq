library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Compara_1 is
port(
	A,B:in std_logic;
	AnteriorMayor, AnteriorMenor, AnteriorIgual: in std_logic;
	Menor, Mayor, Igual: out std_logic
);
end Compara_1;

architecture Behavioral of Compara_1 is

begin
	process(A,B,AnteriorMayor, AnteriorMenor, AnteriorIgual)
		begin
			if ((A>B) or (A=B and AnteriorMayor='1')) then
				Mayor<= '1';
				Menor<='0';
				Igual<='0';
				elsif ((A=B) and (AnteriorMayor='0' and AnteriorMenor='0')) then
					Igual<='1';
					Menor<='0';
					Mayor<='0';
				elsif ((A<B) or (A=B and AnteriorMenor='1')) then
					Menor<='1';
					Mayor<='0';
					Igual<='0';
			end if;
	end process;
end Behavioral;

