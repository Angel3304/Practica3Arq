library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
-----------------------------------------------------------------------------------------------------
entity Alu is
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
end entity;
------------------------------------------------------------------------------------------------------
architecture Behavioral of Alu is
	--Señales
	signal carry_sumador_aux : std_logic;
	signal output_suma_aux : std_logic_vector(14 downto 0);
	signal output_resta_aux : std_logic_vector(14 downto 0);
	signal output_division_aux : std_logic_vector(7 downto 0);
	signal output_multiplicacion_aux : std_logic_vector(16 downto 0);
	signal output_compuertas_aux : std_logic_vector(14 downto 0);
	signal output_complemento2_aux : std_logic_vector(14 downto 0);
	signal output_lsl_aux : std_logic_vector(14 downto 0);
	signal reset_lsl_aux : std_logic := '0';
	signal reset_asr_aux : std_logic := '0';
	signal output_asr_aux : std_logic_vector(14 downto 0);
	
	signal carry_restador_aux : std_logic;
	
	signal carry_multiplicacion_aux : std_logic;
	
	signal residuo_division_aux : std_logic_vector(7 downto 0);
	
	signal sel_compuertas_aux : std_logic_vector(1 downto 0);
	
	signal carry_c2_aux : std_logic;
	
	signal zero : std_logic_vector(8 downto 0);
	signal signo : std_logic_vector(8 downto 0);
	signal acarreo : std_logic_vector(8 downto 0);
	signal overflow : std_logic_vector(8 downto 0);
	
	signal output_menor_aux : std_logic := '0';
	signal output_mayor_aux : std_logic := '0';
	signal output_igual_aux : std_logic := '0';
	
	signal clk : std_logic;
	-----------------------------------------------------------------------------------
	
	--Componentes
		--Sumador
	component Full_adder_Vector_de_bits
		port(
			A, B : in std_logic_vector(14 downto 0);
			Carry : out std_logic;
			Res : out std_logic_vector(14 downto 0);
			flag_zero : out std_logic;
			flag_signo : out std_logic;
			flag_acarreo : out std_logic;	
			flag_overflow : out std_logic
		);
	end component;
	
		--Compuertas
	component Compuertas
		port(
		  input_and_a, input_and_b : in  std_logic_vector(14 downto 0);
		  sel_and   : in  std_logic_vector(1 downto 0);
		  output_and : out std_logic_vector(14 downto 0);
		  flag_zero : out std_logic;
		  flag_signo : out std_logic;
		  flag_acarreo : out std_logic;
		  flag_overflow : out std_logic
	  );
  end component;
  
		--ComplementoA2
	component Complemento2
		port(
			input_c2_a : in std_logic_vector(14 downto 0);
			carry_c2 : out std_logic;
			output_c2_a : out std_logic_vector(14 downto 0);
			flag_zero : out std_logic;
			flag_signo : out std_logic;
			flag_acarreo : out std_logic;	
			flag_overflow : out std_logic
		);
	end component;
	
		--Restador
	component Restador
		port(
			A,B: in std_logic_vector(14 downto 0); 
			ci: in std_logic; 
			co: out std_logic; 
			S:out std_logic_vector(14 downto 0);
			flag_zero: out std_logic;
			flag_signo:out std_logic;
			flag_acarreo:out std_logic;
			flag_overflow:out std_logic
		);	
	end component;
	
		--Multiplicador 
	component multiplicador	
		 port (
			  A, B: in std_logic_vector(7 downto 0);
			  Cout:out std_logic;
			  ResultadoF: out std_logic_vector(16 downto 0);
			  flag_zero: out std_logic;
			  flag_signo:out std_logic;
			  flag_acarreo:out std_logic;
			  flag_overflow:out std_logic
		 );
	 end component;
	
		--Divisor
	component Divi
		port(
			A,B: in std_logic_vector(7 downto 0); 
			R:out std_logic_vector(7 downto 0);
			C:out std_logic_vector(7 downto 0);
			flag_zero: out std_logic;
			flag_signo:out std_logic;
			flag_acarreo:out std_logic;
			flag_overflow:out std_logic
		);
	end component;
	
		--LSL
	component Logic_Shift_Left_Vector
		port(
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
	end component;
	
		--ASR
	component Arithmetic_Shift_Right_Vector
		port(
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
	end component;
	
		--Comparador
	component Comparador_completo
		port(
			A,B:in std_logic_vector(14 downto 0);
			Menor, Mayor, Igual: out std_logic;
			flag_zero: out std_logic;
			flag_signo:out std_logic;
			flag_acarreo:out std_logic;
			flag_overflow:out std_logic
		);
	end component;
begin
--------------------------------------------------------------------------------------
	
	process(sel_alu)
	begin
		case sel_alu is
			when "0000" =>
				sel_compuertas_aux <= "10";
			when "0010" =>
				sel_compuertas_aux <= "00";
			when "0011" => 
				sel_compuertas_aux <= "01";
			when others => 
				NULL;
		end case;	
	end process;
	
	Comp1:Compuertas port map(input_a_alu,input_b_alu,sel_compuertas_aux,output_compuertas_aux,zero(0),signo(0),acarreo(0),overflow(0));
	Comp2:Complemento2 port map(input_a_alu,carry_c2_aux,output_complemento2_aux,zero(1),signo(1),acarreo(1),overflow(1));
	Comp3:Logic_Shift_Left_Vector port map(clk,reset_lsl_aux,input_a_alu,input_b_alu,output_lsl_aux,zero(2),signo(2),acarreo(2),overflow(2));
	Comp4:Arithmetic_Shift_Right_Vector port map(clk,reset_asr_aux,input_a_alu,input_b_alu,output_asr_aux,zero(3),signo(3),acarreo(3),overflow(3));
	Comp5:Full_adder_Vector_de_bits port map(input_a_alu,input_b_alu,carry_sumador_aux,output_suma_aux,zero(4),signo(4),acarreo(4),overflow(4));
	Comp6:Restador port map(input_a_alu,input_b_alu,'0',carry_restador_aux,output_resta_aux,zero(5),signo(5),acarreo(5),overflow(5));
	Comp7:Multiplicador port map(input_a_alu(7 downto 0),input_b_alu(7 downto 0),carry_multiplicacion_aux,output_multiplicacion_aux,zero(6),signo(6),acarreo(6),overflow(6));
	Comp8:Divi port map(input_a_alu(7 downto 0),input_b_alu(7 downto 0),residuo_division_aux,output_division_aux,zero(7),signo(7),acarreo(7),overflow(7));
	Comp9:Comparador_completo port map(input_a_alu,input_b_alu,output_menor_aux,output_mayor_aux,output_igual_aux,zero(8),signo(8),acarreo(8),overflow(8));
	
	process(sel_alu)
	begin
		if sel_alu = "0000" then --Not
			output_alu <= output_compuertas_aux;
			Z <= zero(0);
			S <= signo(0);
			A <= acarreo(0);
			OV <= overflow(0);
		elsif sel_alu = "0001" then --ComplementoA2
			output_alu <= output_complemento2_aux;
			Z <= zero(1);
			S <= signo(1);
			A <= acarreo(1);
			OV <= overflow(1);
		elsif sel_alu = "0010" then --And
			output_alu <= output_compuertas_aux;
			Z <= zero(0);
			S <= signo(0);
			A <= acarreo(0);
			OV <= overflow(0);
		elsif sel_alu = "0011" then --Or
			output_alu <= output_compuertas_aux;
			Z <= zero(0);
			S <= signo(0);
			A <= acarreo(0);
			OV <= overflow(0);
		elsif sel_alu = "0100" then --LSL
			output_alu <= output_lsl_aux;
			Z <= zero(2);
			S <= signo(2);
			A <= acarreo(2);
			OV <= overflow(2);
		elsif sel_alu = "0101" then --ASR
			output_alu <= output_asr_aux;
			Z <= zero(3);
			S <= signo(3);
			A <= acarreo(3);
			OV <= overflow(3);
		elsif sel_alu = "0110" then --Sumador 
			output_alu <= output_suma_aux;
			Z <= zero(4);
			S <= signo(4);
			A <= acarreo(4);
			OV <= overflow(4);
		elsif sel_alu = "0111" then --Restador
			output_alu <= output_resta_aux;
			Z <= zero(5);
			S <= signo(5);
			A <= acarreo(5);
			OV <= overflow(5);
		elsif sel_alu = "1000" then --Multiplicador
			output_alu <= output_multiplicacion_aux(14 downto 0);
			Z <= zero(6);
			S <= signo(6);
			A <= acarreo(6);
			OV <= overflow(6);
		elsif sel_alu = "1001" then --Divisor
			output_alu <= "0000000" & output_division_aux(7 downto 0);
			Z <= zero(7);
			S <= signo(7);
			A <= acarreo(7);
			OV <= overflow(7);
		elsif sel_alu <= "1010" then --Comparador
			if output_menor_aux = '1' then 
				MMI <= "00";
			elsif output_mayor_aux = '1' then 
				MMI <= "01";
			elsif output_igual_aux = '1' then 
				MMI <= "10";
			end if;
			Z <= zero(8);
			S <= signo(8);
			A <= acarreo(8);
			OV <= overflow(8);
		end if;
	end process;
end architecture;	