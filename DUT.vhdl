-- A DUT entity is used to wrap your design so that we can combine it with testbench.
-- This example shows how you can do this for the OR Gate

library ieee;
use ieee.std_logic_1164.all;

entity DUT is
    port(input_vector: in std_logic_vector(63 downto 0);
       	output_vector: out std_logic_vector(32 downto 0));
end entity;

architecture DutWrap of DUT is
   component Dadda_MAC is
     port(
        a, b : in STD_LOGIC_VECTOR(15 downto 0);
         mac : in std_logic_vector(31 downto 0);
        res : out STD_LOGIC_VECTOR(31 downto 0);
        cout : out std_logic
    );
   end component;
begin

   -- input/output vector element ordering is critical,
   -- and must match the ordering in the trace file!
   add_instance: Dadda_MAC 
			port map (
					-- order of inputs B A
					a(15 downto 0) => input_vector(63 downto 48),
					b(15 downto 0) => input_vector(47 downto 32),
					mac(31 downto 0) => input_vector(31 downto 0),
               -- order of output OUTPUT
					res(31 downto 0) => output_vector(31 downto 0),
					cout => output_vector(32));
end DutWrap;