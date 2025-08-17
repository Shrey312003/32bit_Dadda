-- simple gates with trivial architectures
--rool no = 21d170039 
--AND Gate delay = 339 ps
-- XOR = 678 ps
--ABCgate = 439 ps
--C_in_mapG = 678ps
library IEEE;
use IEEE.std_logic_1164.all;
entity andgate is
port (A, B: in std_ulogic;
prod: out std_ulogic);
end entity andgate;
architecture trivial of andgate is
begin
prod <= A AND B AFTER 339 ps;
end architecture trivial;

library IEEE;
use IEEE.std_logic_1164.all;
entity xorgate is
port (A, B: in std_ulogic;
uneq: out std_ulogic);
end entity xorgate;
architecture trivial of xorgate is
begin
uneq <= A XOR B AFTER 678 ps;
end architecture trivial;


library IEEE;
use IEEE.std_logic_1164.all;
entity abcgate is
port (A, B, C: in std_ulogic;
abc: out std_ulogic);
end entity abcgate;
architecture trivial of abcgate is
begin
abc <= A OR (B AND C) AFTER 439 ps;
end architecture trivial;


-- A + C.(A+B) with a trivial architecture


library IEEE;
use IEEE.std_logic_1164.all;
entity Cin_map_G is
port(A, B, Cin: in std_ulogic;
Bit0_G: out std_ulogic);
end entity Cin_map_G;
architecture trivial of Cin_map_G is
begin
Bit0_G <= (A AND B) OR (Cin AND (A OR B)) AFTER 678 ps;
end architecture trivial;

------Half Adder

library ieee;
use ieee.std_logic_1164.all;
entity Half_Adder is
port(A, B: in std_logic;
Sum, Cout: out std_logic);
end entity Half_Adder;

architecture trivial of Half_Adder is
begin
Sum <= A XOR B AFTER 678 ps;
Cout <= A AND B AFTER 339 ps;
end architecture trivial;

------Full Adder

library ieee;
use ieee.std_logic_1164.all;
entity Full_Adder is
port(A, B, Cin: in std_logic;
Sum, Cout: out std_logic);
end entity Full_Adder;

architecture trivial of Full_Adder is
begin
Sum <= A XOR B XOR Cin AFTER 1356 ps;
Cout <= (A AND B) OR (Cin AND (A OR B)) AFTER 678 ps;
end architecture trivial;

