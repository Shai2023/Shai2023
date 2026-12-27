--------------------------------------------------------------------------------
-- VHDL Test Bench Created by ISE for module: Decoder
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY Decoder_TB IS
END Decoder_TB;

ARCHITECTURE behavior OF Decoder_TB IS
    COMPONENT Decoder
    PORT(
         CLK : IN  std_logic;
         R3_0 : IN  std_logic_vector(3 downto 0);
         C3_0 : OUT  std_logic_vector(3 downto 0);
         N3_0 : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;

   signal CLK : std_logic := '0';
   signal R3_0 : std_logic_vector(3 downto 0) := (others => '0');
   signal C3_0 : std_logic_vector(3 downto 0);
   signal N3_0 : std_logic_vector(3 downto 0);
   constant CLK_period : time := 10 ns;

BEGIN
   uut: Decoder PORT MAP (
          CLK => CLK,
          R3_0 => R3_0,
          C3_0 => C3_0,
          N3_0 => N3_0
        );

   CLK_process :process
   begin
        CLK <= '0';
        wait for CLK_period/2;
        CLK <= '1';
        wait for CLK_period/2;
   end process;

   stim_proc: process
   begin
      R3_0 <= "1111";
      wait for 100 ns;
      wait for CLK_period*100000;
      R3_0 <= "1101";
      wait;
   end process;
END;
