library ieee;
use ieee.std_logic_1164.all;
-------------------------------------------------------------------------------------------
entity Restador is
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
end Restador;
---------------------------------------------------------------------------------
architecture recurrente of Restador is
	signal c: std_logic_vector(15 downto 0);
	signal rt:std_logic_vector(14 downto 0);
begin
process(A,B,c,ci)
	begin
	c(0)<= not ci; --acarreo de entrada
	for i in 0 to 14 loop
	rt(i)<= (A(i) xor (not B(i))) xor c(i); -- resta recurrente
	c(i+1)<= ((A(i)and (not B(i)))or (A(i)and c(i))) or ((not B(i))and c(i)); -- acarreo recurrente
	end loop;
 end process;
 co<=c(15);
 S<=rt;
 flag_zero <= '1' when rt = "000000000000000" else '0';
 flag_signo <= rt(14);
 flag_acarreo <= c(15);
 flag_overflow <= (A(14) and not B(14) and not rt(14)) or (not A(14) and B(14) and rt(14));
 end recurrente;