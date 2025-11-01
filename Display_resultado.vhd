library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
------------------------------------------------------------------------------------------------
entity Display_resultado is
	port(
		clk : in std_logic;
		---------------------------------------------
		switch : in std_logic_vector(1 downto 0);
		start : in std_logic;
		reset : in std_logic;
		----------------------------------------------
		Displays : out std_logic_vector(3 downto 0);
		Segmentos : out std_logic_vector(7 downto 0);
		------------------------------------------------
		Z : out std_logic;
		S : out std_logic;
		A : out std_logic;
		OV : out std_logic;
		MMI : out std_logic
	);
end entity;
------------------------------------------------------------------------------------------------
architecture Behavioral of Display_resultado is
	--Señales 
		--Señales rom
	signal input_rom_aux : std_logic_vector(5 downto 0);
	signal output_rom_aux : std_logic_vector(17 downto 0);
		--Señales Execute
	signal output_ex_aux : std_logic_vector(14 downto 0);
	signal delay_10seg_aux : std_logic;
	signal timer_aux : std_logic;
	signal Z_aux : std_logic;
	signal S_aux : std_logic;
	signal A_aux : std_logic;
	signal OV_aux : std_logic;
		--Señales bcd
	signal output_bcd_aux : std_logic_vector(19 downto 0);
		--Señales decodificacion salida BCD
	signal output_uni_aux  : std_logic_vector(7 downto 0);
	signal output_dec_aux  : std_logic_vector(7 downto 0);
	signal output_cen_aux  : std_logic_vector(7 downto 0);
	signal output_mil_aux  : std_logic_vector(7 downto 0);
	signal output_umil_aux : std_logic_vector(7 downto 0);
		--Señales para la pausa del fetch
	signal flag_start1 : std_logic := '0';
	signal flag_start2 : std_logic := '0';
	signal flag_start3 : std_logic := '0';
	signal flag_start4 : std_logic := '0';
		--Señales para controlar el looop
	signal flag_loop : std_logic := '0';
		--Señal para el aumento del fetch
	signal pc_aux : std_logic_vector(5 downto 0);
		--Señal para esperar a que se realice la operacion de la rom
	signal flag_sincro :  std_logic := '0';
	signal cuenta_sincronizacion : integer range 0 to 10;
		--Señal para la multiplexion de la ventana deslizante 
	signal display_ventana_1_aux : std_logic_vector(3 downto 0);
	signal display_ventana_2_aux : std_logic_vector(3 downto 0);
	signal segmentos_ventana_1_aux : std_logic_vector(7 downto 0);
	signal segmentos_ventana_2_aux : std_logic_vector(7 downto 0);
		--Señales para poder ver los segmentos en la pantalla
	signal cuenta_displays : integer range 0 to 60000000;
	signal seleccion_displays_1 : std_logic_vector(1 downto 0) := "00";
		--Señales para espera de 10 segundos y despues el contador 
	signal cuenta_delay_10seg : integer range 0 to 350000000;
	signal flag_delay : std_logic := '0';
		--Señales para decidir si se ve el resultado o la pantalla apagada
	signal displays_ventana : std_logic_vector(3 downto 0);
	signal segmentos_ventana : std_logic_vector(7 downto 0);
	signal displays_apagado : std_logic_vector(3 downto 0) := "1111";
	signal segmentos_apagado : std_logic_vector(7 downto 0) := "11111111";
	------------------------------------------------------------
	
	--Componentes
		--Rom
	component Rom
		port(
			input : in std_logic_vector(5 downto 0);
			output : out std_logic_vector(17 downto 0)
		);
	end component;
	
		--Execute
	component Execute
		port(
			clk : in std_logic;
			input_ex : in std_logic_vector(17 downto 0);
			output_ex : out std_logic_vector(14 downto 0);
			delay_10seg : out std_logic;
			timer : out std_logic;
			Z : out std_logic;
			S : out std_logic;
			A : out std_logic;
			OV : out std_logic
		);
	end component;
	
		--BCD
	component Converti
		Port (
			S : in  std_logic_vector(15 downto 0);
			output_bcd : out std_logic_vector(19 downto 0)
		);
	end component;
	
		--Digitos del display
	component Parte2
		Port ( 
			input : in std_logic_vector(3 downto 0);
			output: out std_logic_vector(7 downto 0)
		);
	end component;
	
		--Multiplexion para la ventana deslizante
	component Multiplexor
		port(
			clk_main : in std_logic;
			num1,num2,num3,num4 :  in std_logic_vector(7 downto 0);
			Displays : out std_logic_vector(3 downto 0);
			Segmentos : out std_logic_vector(7 downto 0)
		);
	end component;
	------------------------------------------------------------
----------------------------------------------------------------------------------------------------------
begin
----------------------------------------------------------------------------------------------------------
	--Proceso de aumento del pc para hacer las microoperaciones de las ecuaciones
	process(clk) 
	begin
		if rising_edge(clk) then 
			case switch is
				when "00" =>
					if start = '1' then 
						if flag_start1 = '0' then --Flag start 1 iniciada en 0, entonces comienza
							if reset = '0' then 
								if flag_loop = '0' then --Es el primer ciclo?, 
									pc_aux <= "000000"; --Al ser el primer ciclo, empieza desde la primera instruccion de la rom 
									flag_loop <= '1'; --A partir de aqui, se hara un aumento de las instrucciones de la rom
								else
									if flag_sincro = '1' then --Se esperan los ciclos de ejecucion 
										if delay_10seg_aux <= '1' then 
											if flag_delay <= '1' then 
												pc_aux <= pc_aux + '1'; --Mientras no llegue a lal instruccion de espera de 10 segundos, seguira sumando datos, 
											end if;
										else
												pc_aux <= pc_aux + '1'; --Mientras no llegue a lal instruccion de espera de 10 segundos, seguira sumando datos, 
										end if;
									end if;
								end if;
							else 
								flag_loop <= '0';
							end if;
						end if;
					end if;
				when "01" =>
					if start = '1' then 
						if flag_start2 = '0' then 
							if reset = '0' then 
								if flag_loop = '0' then 
									pc_aux <= "000111";
									flag_loop <= '1';
								else
									if flag_sincro = '1' then --Se esperan los ciclos de ejecucion 
										if delay_10seg_aux <= '1' then 
											if flag_delay <= '1' then 
												pc_aux <= pc_aux + '1'; --Mientras no llegue a lal instruccion de espera de 10 segundos, seguira sumando datos, 
											end if;
										else
												pc_aux <= pc_aux + '1'; --Mientras no llegue a lal instruccion de espera de 10 segundos, seguira sumando datos, 
										end if;
									end if;
								end if;
							else
								flag_loop <= '0';
							end if;
						end if;
					end if;
				when "10" => 
					if start = '1' then 
						if flag_start3 = '0' then 
							if reset = '0' then 
								if flag_loop = '0' then 
									pc_aux <= "001101";
									flag_loop <= '1';
								else
									if flag_sincro = '1' then --Se esperan los ciclos de ejecucion 
										if delay_10seg_aux <= '1' then 
											if flag_delay <= '1' then 
												pc_aux <= pc_aux + '1'; --Mientras no llegue a lal instruccion de espera de 10 segundos, seguira sumando datos, 
											end if;
										else
												pc_aux <= pc_aux + '1'; --Mientras no llegue a lal instruccion de espera de 10 segundos, seguira sumando datos, 
										end if;
									end if;
								end if;
							else	
								flag_loop <= '0';
							end if;
						end if;
					end if;
				when "11" =>
					if flag_start4 = '0' then 
						pc_aux <= "010111";
					end if;
			end case;
		end if;
	end process;
---------------------------------------------------------------------------------------------------------------------------------------------------------------
	process(clk) --Proceso para la espera de opearciones cuando se resuelve cada instruccion del execute 
	begin
		if rising_edge(clk) then
			if cuenta_sincronizacion < 10	then
				flag_sincro <= '0';
				cuenta_sincronizacion <= cuenta_sincronizacion + 1;
			else 
				flag_sincro <= '1';
				cuenta_sincronizacion <= 0;
			end if;
		end if;
	end process;
-----------------------------------------------------------------------------------------------------------------------------------------------------------------					
	process(clk) --Proceso para cuando se llegue al final de una ecuacion resuelta, se ponga pausa pero si se quiere acceder a las otras ecuaciones, se puede. 
	begin
		if rising_edge(clk) then	--Cuando llega a la ultima intruccion de la rom por cada operacion
			if pc_aux = "000110" then	--se detiene la cuenta y se queda en pausa hasta que fisicamente se cambia 
				flag_start1 <= '1'; --la ecuacion a realizar 
				flag_start2 <= '0';
				flag_start3 <= '0';
				flag_start4 <= '0';
			elsif pc_aux = "001110" then --Se ponen en 0 los otros starts para que en cualquier momento que se desee cambiar de operacion, esta se pueda hacer
				flag_start2 <= '1';
				flag_start3 <= '0';
				flag_start1 <= '0';
				flag_start4 <= '0';
			elsif pc_aux = "010100" then 
				flag_start3 <= '1';
				flag_start1 <= '0';
				flag_start2 <= '0';
				flag_start4 <= '0';
			elsif switch = "11" then 
				flag_start1 <= '0';
				flag_start2 <= '0';
				flag_start3 <= '0';
				flag_start4 <= '1';
			end if;
		end if;
	end process;
----------------------------------------------------------------------------------------------------------------------------------------------------------------
	--Componentes de salida, estos mandan las señales para que se pueda desplegar el resultado 
	Comp1 : Rom port map(pc_aux,output_rom_aux);
	Comp2 : Execute port map(clk,output_rom_aux,output_ex_aux,delay_10seg_aux,timer_aux,Z_aux,S_aux,A_aux,OV_aux);
	Comp3 : Converti port map("0" & output_ex_aux,output_bcd_aux);
	Comp4 : Parte2 port map(output_bcd_aux(3 downto 0),output_uni_aux);
	Comp5 : Parte2 port map(output_bcd_aux(7 downto 4),output_dec_aux);
	Comp6 : Parte2 port map(output_bcd_aux(11 downto 8),output_cen_aux);
	Comp7 : Parte2 port map(output_bcd_aux(15 downto 12),output_mil_aux);
	Comp8 : Parte2 port map(output_bcd_aux(19 downto 16),output_umil_aux);
--------------------------------------------------------------------------------------------------------------------------------------------------------
	--Proceso para esperar 10 segundos cuando la señal del timer sea 1 
	process(delay_10seg_aux)
	begin
		if delay_10seg_aux = '1' then 
			if cuenta_delay_10seg < 10000000 then 
				flag_delay <= '0';
				cuenta_delay_10seg <= cuenta_delay_10seg + 1;
			else
				flag_delay <= '1';
				cuenta_delay_10seg <= 0;
			end if;
		end if;
	end process;
-------------------------------------------------------------------------------------------------------------------------------------------------------	
	--Proceso de multiplexion para ventana deslizante 
	Comp9 : Multiplexor port map(clk,output_uni_aux,output_dec_aux,output_cen_aux,output_mil_aux,display_ventana_1_aux,segmentos_ventana_1_aux);
	Comp10 : Multiplexor port map(clk,output_dec_aux,output_cen_aux,output_mil_aux,output_umil_aux,display_ventana_2_aux,segmentos_ventana_2_aux);
---------------------------------------------------------------------------------------------------
	process(clk) --Proceso de multiplexion del tiempo para poder ver el resutado desplegado en el display
	begin
		if rising_edge(clk) then 
			if cuenta_displays < 60000000 then 
				cuenta_displays <= cuenta_displays + 1;
			else
				seleccion_displays_1 <= seleccion_displays_1 + 1;
				cuenta_displays <= 0;
			end if;
		end if;
	end process;
------------------------------------------------------------------------------------------------------------------------------------------------------
	--Proceso de asignacion de semgnetos para la ventana	deslizante
	process(seleccion_displays_1)
	begin
		case seleccion_displays_1 is
			when "00" => 
				displays_ventana <= display_ventana_1_aux;
				segmentos_ventana <= segmentos_ventana_1_aux;
			when "01" => 
				displays_ventana <= display_ventana_2_aux;
				segmentos_ventana <= segmentos_ventana_2_aux;		
			when "10" => 
				displays_ventana <= display_ventana_1_aux;
				segmentos_ventana <= segmentos_ventana_1_aux;	
			when "11" =>
				displays_ventana <= display_ventana_2_aux;
				segmentos_ventana <= segmentos_ventana_2_aux;
			when others => 
				NULL;
		end case;
	end process;
------------------------------------------------------------------------------------------------------------------------------------------------------------------
	--Proceso de seleccion donde sale primero el mensaje y luego se apagada
	process(timer_aux)
	begin
		if timer_aux = '1' then 
			Displays <= displays_apagado;
			Segmentos <= segmentos_apagado;
		else 
			Displays <= displays_ventana;
			Segmentos <= segmentos_ventana;
		end if;
	end process;
------------------------------------------------------------------------------------------------------------------------------------------------
end architecture;
