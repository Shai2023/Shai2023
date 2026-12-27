library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Decoder is
    Port (
			CLK : in  STD_LOGIC;
            R3_0 : in  STD_LOGIC_VECTOR (3 downto 0);
			C3_0 : out  STD_LOGIC_VECTOR (3 downto 0);
            N3_0 : out  STD_LOGIC_VECTOR (3 downto 0));
end Decoder;

architecture Behavioral of Decoder is

signal sclk :STD_LOGIC_VECTOR(19 downto 0);
begin
	process(CLK)
		begin 
		if CLK'event and CLK = '1' then
			-- 1ms
			if sclk = x"186A0" then 
				--C1
				C3_0<= "0111";
				sclk <= sclk+1;
			-- check row pins
			elsif sclk = x"186A8" then	
				--R1
				if R3_0 = "0111" then
					N3_0 <= "0001";	--1
				--R2
				elsif R3_0 = "1011" then
					N3_0 <= "0100"; --4
				--R3
				elsif R3_0 = "1101" then
					N3_0 <= "0111"; --7
				--R4
				elsif R3_0 = "1110" then
					N3_0 <= "0000"; --0
				end if;
				sclk <= sclk+1;
			-- 2ms
			elsif sclk = x"30D40" then	
				--C2
				C3_0<= "1011";
				sclk <= sclk+1;
			-- check row pins
			elsif sclk = x"30D48" then	
				--R1
				if R3_0 = "0111" then		
					N3_0 <= "0010"; --2
				--R2
				elsif R3_0 = "1011" then
					N3_0 <= "0101"; --5
				--R3
				elsif R3_0 = "1101" then
					N3_0 <= "1000"; --8
				--R4
				elsif R3_0 = "1110" then
					N3_0 <= "1111"; --F
				end if;
				sclk <= sclk+1;	
			--3ms
			elsif sclk = x"493E0" then 
				--C3
				C3_0<= "1101";
				sclk <= sclk+1;
			-- check row pins
			elsif sclk = x"493E8" then 
				--R1
				if R3_0 = "0111" then
					N3_0 <= "0011"; --3	
				--R2
				elsif R3_0 = "1011" then
					N3_0 <= "0110"; --6
				--R3
				elsif R3_0 = "1101" then
					N3_0 <= "1001"; --9
				--R4
				elsif R3_0 = "1110" then
					N3_0 <= "1110"; --E
				end if;
				sclk <= sclk+1;
			--4ms
			elsif sclk = x"61A80" then 			
				--C4
				C3_0<= "1110";
				sclk <= sclk+1;
			-- check row pins
			elsif sclk = x"61A88" then 
				--R1
				if R3_0 = "0111" then
					N3_0 <= "1010"; --A
				--R2
				elsif R3_0 = "1011" then
					N3_0 <= "1011"; --B
				--R3
				elsif R3_0 = "1101" then
					N3_0 <= "1100"; --C
				--R4
				elsif R3_0 = "1110" then
					N3_0 <= "1101"; --D
				end if;
				sclk <= x"00000";	
			else
				sclk <= sclk+1;	
			end if;
		end if;
	end process;
end Behavioral;
