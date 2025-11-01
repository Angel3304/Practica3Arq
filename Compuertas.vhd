library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
------------------------------------------------------------------------
entity Compuertas is
		 Port (
			  input_and_a, input_and_b : in  std_logic_vector(14 downto 0);
			  sel_and   : in  std_logic_vector(1 downto 0);
			  output_and : out std_logic_vector(14 downto 0);
			  flag_zero : out std_logic;
			  flag_signo : out std_logic;
			  flag_acarreo : out std_logic;
			  flag_overflow : out std_logic
		 );
end entity;
--------------------------------------------------------------------
architecture Behavioarl of Compuertas is

	signal output_and_aux : std_logic_vector(14 downto 0);
begin
    proceso_operaciones: process(input_and_a, input_and_b, sel_and)
    begin
        case sel_and is
            when "00" =>  -- AND
                output_and_aux <= input_and_a and input_and_b;
            when "01" =>  -- OR
                output_and_aux <= input_and_a or input_and_b;
				when "10" => -- Componente a 1
					output_and_aux <= not input_and_a;
            when others =>
                output_and_aux <= "000000000000000";  -- Valor por defecto
        end case;
    end process proceso_operaciones;
	
	output_and <= output_and_aux;
	 
	process(output_and_aux)
	begin	
		if output_and_aux = "000000000000000" then 
			flag_zero <= '1';
		else 
			flag_zero <= '0';
		end if;
	end process;
	
	flag_signo <= '0';
	flag_acarreo <= '0';
	flag_overflow <= '0';	
end architecture;
