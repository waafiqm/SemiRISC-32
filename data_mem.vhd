library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity data_mem is
port(
   clk		: in std_logic;
   addr 		: in unsigned(7 downto 0);
   data_in	: in std_logic_vector(31 downto 0);
   wen		: in std_logic;
   en	    	: in std_logic;
   data_out : out std_logic_vector(31 downto 0)
   );
end data_mem;

architecture Behavior of data_mem is
	type RAM is array (0 to 255) of std_logic_vector(31 downto 0); --256 words by 32-bits
	signal DATAMEM : RAM;
	
begin
	process(clk, en, wen)
	begin
	   if(clk'event and clk='0') then --falling edge of clk
			if(en = '0') then --no operation
				data_out <= (others => '0');
			else
				if(wen = '0') then --read
					data_out <= DATAMEM(to_integer(addr));
				end if;
				if(wen = '1') then --write
					DATAMEM(to_integer(addr)) <= data_in;
					data_out <= (others => '0');
				end if;
			end if;
	   end if;
	end process;
end Behavior;