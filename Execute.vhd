library ieee;
use ieee.std_logic_1164.all;
--------------------------------------------------------------------------
entity Execute is 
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
end entity;
-------------------------------------------------------------------------
architecture behavioral of Execute is
	--Señales
	signal input_mux_a_aux : std_logic_vector(3 downto 0);
	signal input_mux_b_aux : std_logic_vector(3 downto 0);
	signal output_mux_a_aux : std_logic_vector(14 downto 0);
	signal output_mux_b_aux : std_logic_vector(14 downto 0);
	
	signal sel_alu_aux : std_logic_vector(3 downto 0);
	signal output_alu_aux : std_logic_vector(14 downto 0);
	signal output_mmi_aux : std_logic_vector(1 downto 0);
	
	signal dato1 : std_logic_vector(14 downto 0);
	signal dato2 : std_logic_vector(14	downto 0);
	
	signal res1,res2,res3,res4,res5,res6,res7 : std_logic_vector(14 downto 0);
	
	signal flag_zero_aux : std_logic;
	signal flag_signo_aux : std_logic;
	signal flag_acarreo_aux : std_logic;
	signal flag_overflow_aux : std_logic;
	----------------------------------------------------
	--Componentes
		--Componente Variables 
	component Mux_numYvar_rom is
		port(
			input : in std_logic_vector(3 downto 0);
			output : out std_logic_vector(14 downto 0)
		);
	end component;
	
		--Componente Alu
	component Alu is
		port(
			input_a_alu : in std_logic_vector(14 downto 0);
			input_b_alu : in std_logic_vector(14 downto 0);
			sel_alu		: in std_logic_vector(3 downto 0);
			Z : out std_logic;
			S : out std_logic;
			A : out std_logic;
			OV : out std_logic;
			MMI : out std_logic_vector(1 downto 0);
			output_alu : out std_logic_vector(14 downto 0)
		);
	end component;
--------------------------------------------------------------------------------------
begin	
	process(input_ex)
	begin
		if rising_edge(clk) then 
			if input_ex(17 downto 12) = "000000" then 
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res1 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "000001" then
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res2 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "000010" then
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				sel_alu_aux     <= input_ex(3 downto 0);	
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				res3 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "000011" then --
				dato1 <= res1(14 downto 0);
				dato2 <= res2(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res4 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "000100" then 
				dato1 <= res4(14 downto 0);
				dato2 <= res3(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res5 <= output_alu_aux;
			-------------------------------------------------------------
			elsif input_ex(17 downto 12) = "000111" then
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res1 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001000" then
				input_mux_a_aux <= input_ex(11 downto 8);
				dato1 <= output_mux_a_aux;
				dato2 <= res1(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res2 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001001" then --
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res3 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001010" then 
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res4 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001011" then --
				dato1 <= res2(14 downto 0);
				dato2 <= res3(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res5 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001100" then 
				dato1 <= res5(14 downto 0);
				dato2 <= res4(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res6 <= output_alu_aux;
			---------------------------------------------
			elsif input_ex(17 downto 12) = "001101" then
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res1 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001110" then
				input_mux_a_aux <= input_ex(11 downto 8);
				dato1 <= output_mux_a_aux;
				dato2 <= res1(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res2 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "001111" then --
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res3 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "010000" then 
				input_mux_a_aux <= input_ex(11 downto 8);
				input_mux_b_aux <= input_ex(7 downto 4);
				dato1 <= output_mux_a_aux;
				dato2 <= output_mux_b_aux;
				sel_alu_aux     <= input_ex(3 downto 0);
				res4 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "010001" then --
				dato1 <= res2(14 downto 0);
				dato2 <= res3(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res5 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "010010" then 
				dato1 <= res4(14 downto 0);
				dato2 <= res5(14 downto 0);
				sel_alu_aux     <= input_ex(3 downto 0);
				res6 <= output_alu_aux;
			elsif input_ex(17 downto 12) = "111111" then 
				res7 <= "000000000000000";
			end if;
		end if;
	end process;
	
	process(input_ex)
	begin
		if rising_edge(clk) then 
			if input_ex(17 downto 12) = "000100" then 
				output_ex <= res5;
				Z <= flag_zero_aux;
				S <= flag_signo_aux;
				A <= flag_acarreo_aux;
				OV <= flag_overflow_aux;
			elsif input_ex(17 downto 12) = "001100" then 
				output_ex <= res6;
				Z <= flag_zero_aux;
				S <= flag_signo_aux;
				A <= flag_acarreo_aux;
				OV <= flag_overflow_aux;	
			elsif input_ex(17 downto 12) = "010010" then 
				output_ex <= res6;
				Z <= flag_zero_aux;
				S <= flag_signo_aux;
				A <= flag_acarreo_aux;
				OV <= flag_overflow_aux;
			elsif input_ex(17 downto 12) = "111111" then 
				output_ex <= res7;
			elsif input_ex(17 downto 12) = "010101" then 
				delay_10seg <= '1';
				timer <= '0';
			elsif input_ex(17 downto 12) = "010110" then 
				delay_10seg <= '0';
				timer <= '1';
			end if;
		end if;
	end process;
	
	Comp1:Mux_numYvar_rom port map(input_mux_a_aux,output_mux_a_aux);
	Comp2:Mux_numYvar_rom port map(input_mux_b_aux,output_mux_b_aux);
	Comp3:Alu port map(dato1,dato2,sel_alu_aux,flag_zero_aux,flag_signo_aux,flag_acarreo_aux,flag_overflow_aux,output_mmi_aux,output_alu_aux);
end architecture;