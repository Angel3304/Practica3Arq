library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;	
------------------------------------------------------------------------------
entity Multiplexor is
		port(
			clk_main : in std_logic;
			num1,num2,num3,num4 :  in std_logic_vector(7 downto 0);
			Displays : out std_logic_vector(3 downto 0);
			Segmentos : out std_logic_vector(7 downto 0)
		);
end entity;
architecture Behavioral of Multiplexor is
	signal Cuenta : integer range 0 to 100000;
	signal Seleccion : std_logic_vector(1 downto 0) := "00";
	signal Mostrar : std_logic_vector(3 downto 0) := "0000";

---------------------------------------------------------------------------------
begin
	--Conteo clk
	process(clk_main)
	begin
		if rising_edge(clk_main) then
			if Cuenta < 100000 then 
				Cuenta <= Cuenta + 1;
			else
				Seleccion <= Seleccion + 1;
				Cuenta <= 0;
			end if;
		end if;
	end process;
	
	--Mostrando displays
	process(Seleccion)
	begin
		case Seleccion is
			when "00" =>
				Mostrar <= "1110";
			when "01" =>
				Mostrar <= "1101";
			when "10" =>
				Mostrar <= "1011";
			when "11" => 
				Mostrar <= "0111";
			when others => 
				Mostrar <= "1111";
		end case;
		
		case Mostrar is 
			when "1110" =>
				Segmentos <= num1;
			when "1101" =>
				Segmentos <= num2;
			when "1011" =>
				Segmentos <= num3;
			when "0111" => 
				Segmentos <= num4;
			when others =>
				Segmentos <= "11111111";
		end case;
	end process;
	
	Displays <= Mostrar;
end architecture;