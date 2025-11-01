library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;
---------------------------------------------------------------------------------
entity Mux_numYvar_rom is
	port(
		input : in std_logic_vector(3 downto 0);
		output : out std_logic_vector(14 downto 0)
	);
end entity;
----------------------------------------------------------------------------------
architecture behavioral of Mux_numYvar_rom is
begin
	process(input)
	begin
		case input is
			--Numeros de las ecuaciones
			when "0000" =>
				output <= "000000000010001"; --17
			when "0001" =>
				output <= "000000000011001"; --25
			when "0010" => 
				output <= "000000000000100"; --4
			when "0011" =>
				output <= "000000000001010"; --10	
			when "0100" =>
				output <= "000000000011110"; --30
			when "0101" => 
				output <= "000000000000010"; --2
			when "0110" =>
				output <= "000000000000111"; --7
			--Numeros constantes
				--Constate w
			when "0111" =>
				output <= "000000000000001"; --1
				--Constante x
			when "1000" =>
				output <= "000000000000010"; --2
				--Constante y
			when "1001" =>
				output <= "000000000000011"; --3
				--Constante z
			when "1010" =>
				output <= "000000000000100"; --4
			when others =>
				output <= "111111111111111";
		end case;
	end process;
end architecture; 
