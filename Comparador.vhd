library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparador_completo is
port(
	A,B:in std_logic_vector(14 downto 0);
	Menor, Mayor, Igual: out std_logic;
	flag_zero: out std_logic;
	flag_signo:out std_logic;
	flag_acarreo:out std_logic;
	flag_overflow:out std_logic
);
end Comparador_completo;

architecture Behavioral of Comparador_completo is

signal AnteriorMayor, AnteriorMenor, AnteriorIgual: std_logic_vector(14 downto 0):="000000000000000";
	component Compara_1 is
		port(
			A,B:in std_logic;
			AnteriorMayor, AnteriorMenor, AnteriorIgual: in std_logic;
			Menor, Mayor, Igual: out std_logic
		);
	end component;
begin

AnteriorIgual(0)<='1';
	
	COMP1: Compara_1 port map(
		A=>A(0),
		B=>B(0),
		AnteriorMayor=>AnteriorMayor(0),	
		AnteriorIgual=>AnteriorIgual(0),
		AnteriorMenor=>AnteriorMenor(0),
		Mayor=>AnteriorMayor(1),
		Igual=>AnteriorIgual(1),
		Menor=>AnteriorMenor(1)
	);
	
	COMP2: Compara_1 port map(
		A=>A(1),
		B=>B(1),
		AnteriorMayor=>AnteriorMayor(1),	
		AnteriorIgual=>AnteriorIgual(1),
		AnteriorMenor=>AnteriorMenor(1),
		Mayor=>AnteriorMayor(2),
		Igual=>AnteriorIgual(2),
		Menor=>AnteriorMenor(2)
	);
	
	COMP3: Compara_1 port map(
		A=>A(2),
		B=>B(2),
		AnteriorMayor=>AnteriorMayor(2),	
		AnteriorIgual=>AnteriorIgual(2),
		AnteriorMenor=>AnteriorMenor(2),
		Mayor=>AnteriorMayor(3),
		Igual=>AnteriorIgual(3),
		Menor=>AnteriorMenor(3)
	);
	
	COMP4: Compara_1 port map(
		A=>A(3),
		B=>B(3),
		AnteriorMayor=>AnteriorMayor(3),	
		AnteriorIgual=>AnteriorIgual(3),
		AnteriorMenor=>AnteriorMenor(3),
		Mayor=>AnteriorMayor(4),
		Igual=>AnteriorIgual(4),
		Menor=>AnteriorMenor(4)
	);
	
	
	COMP5: Compara_1 port map(
		A=>A(4),
		B=>B(4),
		AnteriorMayor=>AnteriorMayor(4),	
		AnteriorIgual=>AnteriorIgual(4),
		AnteriorMenor=>AnteriorMenor(4),
		Mayor=>AnteriorMayor(5),
		Igual=>AnteriorIgual(5),
		Menor=>AnteriorMenor(5)
	);
	
	COMP6: Compara_1 port map(
		A=>A(5),
		B=>B(5),
		AnteriorMayor=>AnteriorMayor(5),	
		AnteriorIgual=>AnteriorIgual(5),
		AnteriorMenor=>AnteriorMenor(5),
		Mayor=>AnteriorMayor(6),
		Igual=>AnteriorIgual(6),
		Menor=>AnteriorMenor(6)
	);
	
	COMP7: Compara_1 port map(
		A=>A(6),
		B=>B(6),
		AnteriorMayor=>AnteriorMayor(6),	
		AnteriorIgual=>AnteriorIgual(6),
		AnteriorMenor=>AnteriorMenor(6),
		Mayor=>AnteriorMayor(7),
		Igual=>AnteriorIgual(7),
		Menor=>AnteriorMenor(7)
	);
	
	COMP8: Compara_1 port map(
		A=>A(7),
		B=>B(7),
		AnteriorMayor=>AnteriorMayor(7),	
		AnteriorIgual=>AnteriorIgual(7),
		AnteriorMenor=>AnteriorMenor(7),
		Mayor=>AnteriorMayor(8),
		Igual=>AnteriorIgual(8),
		Menor=>AnteriorMenor(8)
	);
	
	COMP9: Compara_1 port map(
		A=>A(8),
		B=>B(8),
		AnteriorMayor=>AnteriorMayor(8),	
		AnteriorIgual=>AnteriorIgual(8),
		AnteriorMenor=>AnteriorMenor(8),
		Mayor=>AnteriorMayor(9),
		Igual=>AnteriorIgual(9),
		Menor=>AnteriorMenor(9)
	);
	
	COMP10: Compara_1 port map(
		A=>A(9),
		B=>B(9),
		AnteriorMayor=>AnteriorMayor(9),	
		AnteriorIgual=>AnteriorIgual(9),
		AnteriorMenor=>AnteriorMenor(9),
		Mayor=>AnteriorMayor(10),
		Igual=>AnteriorIgual(10),
		Menor=>AnteriorMenor(10)
	);
	
	COMP11: Compara_1 port map(
		A=>A(10),
		B=>B(10),
		AnteriorMayor=>AnteriorMayor(10),	
		AnteriorIgual=>AnteriorIgual(10),
		AnteriorMenor=>AnteriorMenor(10),
		Mayor=>AnteriorMayor(11),
		Igual=>AnteriorIgual(11),
		Menor=>AnteriorMenor(11)
	);
	
	COMP12: Compara_1 port map(
		A=>A(11),
		B=>B(11),
		AnteriorMayor=>AnteriorMayor(11),	
		AnteriorIgual=>AnteriorIgual(11),
		AnteriorMenor=>AnteriorMenor(11),
		Mayor=>AnteriorMayor(12),
		Igual=>AnteriorIgual(12),
		Menor=>AnteriorMenor(12)
	);
	
	COMP13: Compara_1 port map(
		A=>A(12),
		B=>B(12),
		AnteriorMayor=>AnteriorMayor(12),	
		AnteriorIgual=>AnteriorIgual(12),
		AnteriorMenor=>AnteriorMenor(12),
		Mayor=>AnteriorMayor(13),
		Igual=>AnteriorIgual(13),
		Menor=>AnteriorMenor(13)
	);
	
	COMP14: Compara_1 port map(
		A=>A(13),
		B=>B(13),
		AnteriorMayor=>AnteriorMayor(13),	
		AnteriorIgual=>AnteriorIgual(13),
		AnteriorMenor=>AnteriorMenor(13),
		Mayor=>AnteriorMayor(14),
		Igual=>AnteriorIgual(14),
		Menor=>AnteriorMenor(14)
	);
	
	--Analisis con complemento a2
	process(A,B,AnteriorMayor,AnteriorMenor,AnteriorIgual)
		begin
			--Mismo signo
			if((A(14)='1' and B(14)='1') or (A(14)='0' and B(14)='0')) then
				Mayor<=AnteriorMayor(14);
				Igual<=AnteriorIgual(14);
				Menor<=AnteriorMenor(14);
			--A+ y B-
			elsif (A(14)='0' and B(14)='1') then
				if(AnteriorMenor(14)='1' or AnteriorIgual(14)='1') then
					Mayor<='1';
					Igual<='0';
					Menor<='0';
				end if;
				--A- y B+
			elsif(A(14)='1' and B(14)='0') then
				if(AnteriorMayor(14)='1' or AnteriorIgual(14)='1') then
					Mayor<='0';
					Igual<='0';
					Menor<='1';
				end if;
			end if;
	end process;
	process(A,B)
		begin
		if (A="000000000000000" and B="000000000000000") then
			flag_zero<='1';
		else
			flag_zero<='0';
		end if;
	end process;
	flag_signo <= A(14);
	flag_acarreo<= '0';
	flag_overflow<= '0';
end Behavioral;