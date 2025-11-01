library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Converti is
    Port (
        S : in  std_logic_vector(15 downto 0);
		  output_bcd : out std_logic_vector(19 downto 0)
    );
end Converti;

architecture Behavioral of Converti is
	signal P:std_logic_vector(19 downto 0):=(others=>'0');
	signal UNI, DEC, CEN, MIL, UMIL:std_logic_vector(3 downto 0);
begin
		process (S)
        variable Temp : std_logic_vector(35 downto 0);
    begin
			for i in 0 to 35 loop
				Temp(i):='0';
			end loop;
			Temp(15 downto 0):= S(15 downto 0);
			for i in 0 to 15 loop 
				if Temp(19 downto 16) >4 then--- U
					Temp(19 downto 16):=Temp(19 downto 16)+3;
				end if;
			if Temp(23 downto 20) >4 then --- D
					Temp(23 downto 20):=Temp(23 downto 20)+3;
				end if;
			if Temp(27 downto 24) >4 then --- C
					Temp(27 downto 24):=Temp(27 downto 24)+3;
				end if;
			if Temp(31 downto 28) >4 then --- M
					Temp(31 downto 28):=Temp(31 downto 28)+3;
				end if;
			if Temp(35 downto 32) >4 then --- UM
					Temp(35 downto 32):=Temp(35 downto 32)+3;
				end if;
			Temp(35 downto 1):=Temp(34 downto 0);
			end loop;
			output_bcd<=Temp(35 downto 16);		
		end process;
end Behavioral;