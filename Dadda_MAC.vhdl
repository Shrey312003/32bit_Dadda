----16 bit dadda multiplier
----21D170039

library ieee;
use ieee.std_logic_1164.all;


entity Dadda_MAC is 
port(a,b: in std_logic_vector(15 downto 0);
	  mac: in std_logic_vector(31 downto 0);
	  res: out std_logic_vector(31 downto 0);
	 cout: out std_logic);
end entity Dadda_MAC;

architecture struct of Dadda_MAC is 

signal L0  : std_logic_vector(15 downto 0):= (others => '0');
signal L1  : std_logic_vector(15 downto 0):= (others => '0'); 
signal L2  : std_logic_vector(15 downto 0):= (others => '0');
signal L3  : std_logic_vector(15 downto 0):= (others => '0');
signal L4  : std_logic_vector(15 downto 0):= (others => '0');
signal L5  : std_logic_vector(15 downto 0):= (others => '0'); 
signal L6  : std_logic_vector(15 downto 0):= (others => '0');
signal L7  : std_logic_vector(15 downto 0):= (others => '0');
signal L8  : std_logic_vector(15 downto 0):= (others => '0');
signal L9  : std_logic_vector(15 downto 0):= (others => '0'); 
signal L10 : std_logic_vector(15 downto 0):= (others => '0');
signal L11 : std_logic_vector(15 downto 0):= (others => '0');
signal L12 : std_logic_vector(15 downto 0):= (others => '0');
signal L13 : std_logic_vector(15 downto 0):= (others => '0'); 
signal L14 : std_logic_vector(15 downto 0):= (others => '0');
signal L15 : std_logic_vector(15 downto 0):= (others => '0');
signal FAS : std_logic_vector(223 downto 0):= (others => '0');
signal FAC : std_logic_vector(223 downto 0):= (others => '0');
signal HAS : std_logic_vector(15 downto 0):= (others => '0');
signal HAC : std_logic_vector(15 downto 0):= (others => '0');
signal in1 : std_logic_vector(31 downto 0):= (others => '0');
signal in2 : std_logic_vector(31 downto 0):= (others => '0');
signal sum1 : std_logic_vector(31 downto 0):= (others => '0');
signal c_out : std_logic;

component brentkung is
    port(
        a,b: in std_logic_vector(31 downto 0);
        s: out std_logic_vector(31 downto 0);
        cout: out std_logic;
        cin: in std_logic
    );
end component;

component andgate is
port (A, B: in std_logic;
prod: out std_logic);
end component andgate;

component xorgate is
port (A, B: in std_logic;
uneq: out std_logic);
end component xorgate;

component abcgate is
port (A, B, C: in std_logic;
abc: out std_logic);
end component abcgate;

component Cin_map_G is
port(A, B, Cin: in std_logic;
Bit0_G: out std_logic);
end component Cin_map_G;

component Half_Adder is
port (A, B: in std_logic;
Sum, Cout: out std_logic);
end component Half_Adder;

component Full_Adder is
port (A, B, Cin: in std_logic;
Sum, Cout: out std_logic);
end component Full_Adder;


begin
-----------------------------------------
loop0: for i in 0 to 15 generate
L00 : andgate port map(A=>a(i), B=>b(0), prod=>L0(i));---a x b(0)
L100 : andgate port map(A=>a(i), B=>b(1), prod=>L1(i));---a x b(1)
L20 : andgate port map(A=>a(i), B=>b(2), prod=>L2(i));---a x b(2)
L30 : andgate port map(A=>a(i), B=>b(3), prod=>L3(i));---a x b(3)
L40 : andgate port map(A=>a(i), B=>b(4), prod=>L4(i));---a x b(4)
L50 : andgate port map(A=>a(i), B=>b(5), prod=>L5(i));---a x b(5)
L60 : andgate port map(A=>a(i), B=>b(6), prod=>L6(i));---a x b(6)
L70 : andgate port map(A=>a(i), B=>b(7), prod=>L7(i));---a x b(7)
L80 : andgate port map(A=>a(i), B=>b(8), prod=>L8(i));---a x b(8)
L90 : andgate port map(A=>a(i), B=>b(9), prod=>L9(i));---a x b(9)
L1000: andgate port map(A=>a(i), B=>b(10), prod=>L10(i));---a x b(10)
L110: andgate port map(A=>a(i), B=>b(11), prod=>L11(i));---a x b(11)
L120: andgate port map(A=>a(i), B=>b(12), prod=>L12(i));---a x b(12)
L130: andgate port map(A=>a(i), B=>b(13), prod=>L13(i));---a x b(13)
L140: andgate port map(A=>a(i), B=>b(14), prod=>L14(i));---a x b(14)
L150: andgate port map(A=>a(i), B=>b(15), prod=>L15(i));---a x b(15)
end generate;
-----------------------------------------
ha0: Half_Adder port map(A=>mac(12), B=>L0(12), Sum=>HAS(0), Cout=>HAC(0));
fa0: Full_Adder port map(A=>mac(13), B=>L0(13), Cin=>L1(11), Sum=>FAS(0), Cout=>FAC(0));
ha1: Half_Adder port map(A=>L2(11), B=>L3(10), Sum=>HAS(1), Cout=>HAC(1));
fa1: Full_Adder port map(A=>mac(14), B=>L0(14), Cin=>L1(13), Sum=>FAS(1), Cout=>FAC(1));
fa2: Full_Adder port map(A=>L2(12), B=>L3(11), Cin=>L4(10), Sum=>FAS(2), Cout=>FAC(2));
ha2: Half_Adder port map(A=>L5(9), B=>L6(8), Sum=>HAS(2), Cout=>HAC(2));
fa3: Full_Adder port map(A=>mac(15), B=>L0(15), Cin=>L1(14), Sum=>FAS(3), Cout=>FAC(3));
fa4: Full_Adder port map(A=>L2(13), B=>L3(12), Cin=>L4(11), Sum=>FAS(4), Cout=>FAC(4));
fa5: Full_Adder port map(A=>L5(10), B=>L6(9), Cin=>L7(8), Sum=>FAS(5), Cout=>FAC(5));
ha3: Half_Adder port map(A=>L8(7), B=>L9(6), Sum=>HAS(3), Cout=>HAC(3));
fa6: Full_Adder port map(A=>mac(16), B=>L1(15), Cin=>L2(14), Sum=>FAS(6), Cout=>FAC(6));
fa7: Full_Adder port map(A=>L3(13), B=>L4(12), Cin=>L5(11), Sum=>FAS(7), Cout=>FAC(7));
fa8: Full_Adder port map(A=>L6(10), B=>L7(9), Cin=>L8(8), Sum=>FAS(8), Cout=>FAC(8));
ha4: Half_Adder port map(A=>L9(7), B=>L10(6), Sum=>HAS(4), Cout=>HAC(4));
fa9: Full_Adder port map(A=>mac(17), B=>L2(15), Cin=>L3(14), Sum=>FAS(9), Cout=>FAC(9));
fa10: Full_Adder port map(A=>L4(13), B=>L5(12), Cin=>L6(11), Sum=>FAS(10), Cout=>FAC(10));
fa11: Full_Adder port map(A=>L7(10), B=>L8(9), Cin=>L9(8), Sum=>FAS(11), Cout=>FAC(11));
fa12: Full_Adder port map(A=>mac(18), B=>L3(15), Cin=>L4(14), Sum=>FAS(12), Cout=>FAC(12));
fa13: Full_Adder port map(A=>L5(13), B=>L6(12), Cin=>L7(11), Sum=>FAS(13), Cout=>FAC(13));
fa14: Full_Adder port map(A=>mac(19), B=>L4(15), Cin=>L5(14), Sum=>FAS(14), Cout=>FAC(14));
--First Reduction ends here
-----------------------------------------
ha5: Half_Adder port map(A=>mac(8), B=>L0(8), Sum=>HAS(5), Cout=>HAC(5));
fa15: Full_Adder port map(A=>L2(7), B=>L3(6), Cin=>L4(5), Sum=>FAS(15), Cout=>FAC(15));
ha10: Half_Adder port map(A=>mac(9), B=>L0(9), Sum=>HAS(10), Cout=>HAC(10));
fa17: Full_Adder port map(A=>mac(10), B=>L0(10), Cin=>L1(9), Sum=>FAS(17), Cout=>FAC(17));
fa18: Full_Adder port map(A=>L2(8), B=>L3(7), Cin=>L4(6), Sum=>FAS(18), Cout=>FAC(18));
ha6: Half_Adder port map(A=>L8(2), B=>L9(1), Sum=>HAS(6), Cout=>HAC(6));
fa20: Full_Adder port map(A=>mac(11), B=>L0(11), Cin=>L1(10), Sum=>FAS(20), Cout=>FAC(20));
fa21: Full_Adder port map(A=>L2(9), B=>L3(8), Cin=>L4(7), Sum=>FAS(21), Cout=>FAC(21));
fa22: Full_Adder port map(A=>L5(6), B=>L6(5), Cin=>L7(4), Sum=>FAS(22), Cout=>FAC(22));
ha11: Half_Adder port map(A=>L8(3), B=>L9(2), Sum=>HAS(11), Cout=>HAC(11));
fa24: Full_Adder port map(A=>L1(11), B=>L2(10), Cin=>L3(9), Sum=>FAS(24), Cout=>FAC(24));
fa25: Full_Adder port map(A=>L4(8), B=>L5(7), Cin=>L6(6), Sum=>FAS(25), Cout=>FAC(25));
fa26: Full_Adder port map(A=>L7(5), B=>L8(4), Cin=>L9(3), Sum=>FAS(26), Cout=>FAC(26));
fa27: Full_Adder port map(A=>L10(2), B=>L11(1), Cin=>L12(0), Sum=>FAS(27), Cout=>FAC(27));
fa28: Full_Adder port map(A=>L4(9), B=>L5(8), Cin=>L6(7), Sum=>FAS(28), Cout=>FAC(28));
fa29: Full_Adder port map(A=>L7(6), B=>L8(5), Cin=>L9(4), Sum=>FAS(29), Cout=>FAC(29));
fa30: Full_Adder port map(A=>L10(3), B=>L11(2), Cin=>L12(1), Sum=>FAS(30), Cout=>FAC(30));
fa31: Full_Adder port map(A=>L13(0), B=>HAC(0), Cin=>FAS(0), Sum=>FAS(31), Cout=>FAC(31));
fa32: Full_Adder port map(A=>L7(7), B=>L8(6), Cin=>L9(5), Sum=>FAS(32), Cout=>FAC(32));
fa33: Full_Adder port map(A=>L10(4), B=>L11(3), Cin=>L12(2), Sum=>FAS(33), Cout=>FAC(33));
fa34: Full_Adder port map(A=>L13(1), B=>L14(0), Cin=>HAC(1), Sum=>FAS(34), Cout=>FAC(34));
fa35: Full_Adder port map(A=>HAS(2), B=>FAC(0), Cin=>FAS(1), Sum=>FAS(35), Cout=>FAC(35));
fa36: Full_Adder port map(A=>L10(5), B=>L11(4), Cin=>L12(3), Sum=>FAS(36), Cout=>FAC(36));
fa37: Full_Adder port map(A=>L13(2), B=>L14(1), Cin=>L15(0), Sum=>FAS(37), Cout=>FAC(37));
fa38: Full_Adder port map(A=>HAC(2), B=>HAS(3), Cin=>FAC(1), Sum=>FAS(38), Cout=>FAC(38));
fa39: Full_Adder port map(A=>FAC(2), B=>FAS(3), Cin=>FAS(4), Sum=>FAS(39), Cout=>FAC(39));
fa40: Full_Adder port map(A=>L11(5), B=>L12(4), Cin=>L13(3), Sum=>FAS(40), Cout=>FAC(40));
fa41: Full_Adder port map(A=>L14(2), B=>L15(1), Cin=>HAS(4), Sum=>FAS(41), Cout=>FAC(41));
fa42: Full_Adder port map(A=>HAC(3), B=>FAS(6), Cin=>FAS(7), Sum=>FAS(42), Cout=>FAC(42));
fa43: Full_Adder port map(A=>FAS(8), B=>FAC(3), Cin=>FAC(4), Sum=>FAS(43), Cout=>FAC(43));
fa44: Full_Adder port map(A=>L10(7), B=>L11(6), Cin=>L12(5), Sum=>FAS(44), Cout=>FAC(44));
fa45: Full_Adder port map(A=>L13(4), B=>L14(3), Cin=>L15(2), Sum=>FAS(45), Cout=>FAC(45));
fa46: Full_Adder port map(A=>FAC(6), B=>FAC(7), Cin=>FAC(8), Sum=>FAS(46), Cout=>FAC(46));
fa47: Full_Adder port map(A=>HAC(4), B=>FAS(9), Cin=>FAS(10), Sum=>FAS(47), Cout=>FAC(47));
fa48: Full_Adder port map(A=>L8(10), B=>L9(9), Cin=>L10(8), Sum=>FAS(48), Cout=>FAC(48));
fa49: Full_Adder port map(A=>L11(7), B=>L12(6), Cin=>L13(5), Sum=>FAS(49), Cout=>FAC(49));
fa50: Full_Adder port map(A=>L14(4), B=>L15(3), Cin=>FAS(12), Sum=>FAS(50), Cout=>FAC(50));
fa51: Full_Adder port map(A=>FAS(13), B=>FAC(9), Cin=>FAC(10), Sum=>FAS(51), Cout=>FAC(51));
fa52: Full_Adder port map(A=>L6(13), B=>L7(12), Cin=>L8(11), Sum=>FAS(52), Cout=>FAC(52));
fa53: Full_Adder port map(A=>L9(10), B=>L10(9), Cin=>L11(8), Sum=>FAS(53), Cout=>FAC(53));
fa54: Full_Adder port map(A=>L12(7), B=>L13(6), Cin=>L14(5), Sum=>FAS(54), Cout=>FAC(54));
fa55: Full_Adder port map(A=>L15(4), B=>FAC(12), Cin=>FAC(13), Sum=>FAS(55), Cout=>FAC(55));
fa56: Full_Adder port map(A=>mac(20), B=>L5(15), Cin=>L6(14), Sum=>FAS(56), Cout=>FAC(56));
fa57: Full_Adder port map(A=>L7(13), B=>L8(12), Cin=>L9(11), Sum=>FAS(57), Cout=>FAC(57));
fa58: Full_Adder port map(A=>L10(10), B=>L11(9), Cin=>L12(8), Sum=>FAS(58), Cout=>FAC(58));
fa59: Full_Adder port map(A=>L13(7), B=>L14(6), Cin=>L15(5), Sum=>FAS(59), Cout=>FAC(59));
fa60: Full_Adder port map(A=>mac(21), B=>L6(15), Cin=>L7(14), Sum=>FAS(60), Cout=>FAC(60));
fa61: Full_Adder port map(A=>L8(13), B=>L9(12), Cin=>L10(11), Sum=>FAS(61), Cout=>FAC(61));
fa62: Full_Adder port map(A=>L11(10), B=>L12(9), Cin=>L13(8), Sum=>FAS(62), Cout=>FAC(62));
fa63: Full_Adder port map(A=>mac(22), B=>L7(15), Cin=>L8(14), Sum=>FAS(63), Cout=>FAC(63));
fa64: Full_Adder port map(A=>L9(13), B=>L10(12), Cin=>L11(11), Sum=>FAS(64), Cout=>FAC(64));
fa65: Full_Adder port map(A=>mac(23), B=>L8(15), Cin=>L9(14), Sum=>FAS(65), Cout=>FAC(65));
--Second Reduction ends here
-----------------------------------------
ha7: Half_Adder port map(A=>mac(5), B=>L0(5), Sum=>HAS(7), Cout=>HAC(7));
ha8: Half_Adder port map(A=>mac(6), B=>L0(6), Sum=>HAS(8), Cout=>HAC(8));
fa66: Full_Adder port map(A=>L1(5), B=>L2(4), Cin=>L3(3), Sum=>FAS(66), Cout=>FAC(66));
ha9: Half_Adder port map(A=>mac(7), B=>L0(7), Sum=>HAS(9), Cout=>HAC(9));
fa67: Full_Adder port map(A=>L1(6), B=>L2(5), Cin=>L3(4), Sum=>FAS(67), Cout=>FAC(67));
fa68: Full_Adder port map(A=>L4(3), B=>L5(2), Cin=>L6(1), Sum=>FAS(68), Cout=>FAC(68));
fa69: Full_Adder port map(A=>L2(6), B=>L3(5), Cin=>L4(4), Sum=>FAS(69), Cout=>FAC(69));
fa70: Full_Adder port map(A=>L5(3), B=>L6(2), Cin=>L7(1), Sum=>FAS(70), Cout=>FAC(70));
fa71: Full_Adder port map(A=>L8(0), B=>L1(7), Cin=>HAS(5), Sum=>FAS(71), Cout=>FAC(71));
fa72: Full_Adder port map(A=>L5(4), B=>L6(3), Cin=>L7(2), Sum=>FAS(72), Cout=>FAC(72));
fa73: Full_Adder port map(A=>L8(1), B=>L9(0), Cin=>HAC(5), Sum=>FAS(73), Cout=>FAC(73));
fa16: Full_Adder port map(A=>HAS(15), B=>FAS(16), Cin=>L1(8), Sum=>FAS(16), Cout=>FAC(16));
fa19: Full_Adder port map(A=>L5(5), B=>L6(4), Cin=>L7(3), Sum=>FAS(19), Cout=>FAC(19));
fa23: Full_Adder port map(A=>L10(0), B=>FAC(15), Cin=>HAC(10), Sum=>FAS(23), Cout=>FAC(23));
fa74: Full_Adder port map(A=>FAS(17), B=>FAS(18), Cin=>HAS(6), Sum=>FAS(74), Cout=>FAC(74));
fa75: Full_Adder port map(A=>L10(1), B=>L11(0), Cin=>FAC(17), Sum=>FAS(75), Cout=>FAC(75));
fa76: Full_Adder port map(A=>FAC(18), B=>HAC(6), Cin=>FAS(20), Sum=>FAS(76), Cout=>FAC(76));
fa77: Full_Adder port map(A=>FAS(21), B=>FAS(22), Cin=>HAS(11), Sum=>FAS(77), Cout=>FAC(77));
fa78: Full_Adder port map(A=>HAS(0), B=>FAS(24), Cin=>FAS(25), Sum=>FAS(78), Cout=>FAC(78));
fa79: Full_Adder port map(A=>FAS(26), B=>FAS(27), Cin=>FAC(20), Sum=>FAS(79), Cout=>FAC(79));
fa80: Full_Adder port map(A=>FAC(21), B=>FAC(22), Cin=>HAC(11), Sum=>FAS(80), Cout=>FAC(80));
fa81: Full_Adder port map(A=>HAS(1), B=>FAC(24), Cin=>FAC(25), Sum=>FAS(81), Cout=>FAC(81));
fa82: Full_Adder port map(A=>FAC(26), B=>FAC(27), Cin=>FAS(28), Sum=>FAS(82), Cout=>FAC(82));
fa83: Full_Adder port map(A=>FAS(29), B=>FAS(30), Cin=>FAS(31), Sum=>FAS(83), Cout=>FAC(83));
fa84: Full_Adder port map(A=>FAS(2), B=>FAC(28), Cin=>FAC(29), Sum=>FAS(84), Cout=>FAC(84));
fa85: Full_Adder port map(A=>FAC(30), B=>FAC(31), Cin=>FAS(32), Sum=>FAS(85), Cout=>FAC(85));
fa86: Full_Adder port map(A=>FAS(33), B=>FAS(34), Cin=>FAS(35), Sum=>FAS(86), Cout=>FAC(86));
fa87: Full_Adder port map(A=>FAS(5), B=>FAC(32), Cin=>FAC(33), Sum=>FAS(87), Cout=>FAC(87));
fa88: Full_Adder port map(A=>FAC(34), B=>FAC(35), Cin=>FAS(36), Sum=>FAS(88), Cout=>FAC(88));
fa89: Full_Adder port map(A=>FAS(37), B=>FAS(38), Cin=>FAS(39), Sum=>FAS(89), Cout=>FAC(89));
fa90: Full_Adder port map(A=>FAC(5), B=>FAC(36), Cin=>FAC(37), Sum=>FAS(90), Cout=>FAC(90));
fa91: Full_Adder port map(A=>FAC(38), B=>FAC(39), Cin=>FAS(40), Sum=>FAS(91), Cout=>FAC(91));
fa92: Full_Adder port map(A=>FAS(41), B=>FAS(42), Cin=>FAS(43), Sum=>FAS(92), Cout=>FAC(92));
fa93: Full_Adder port map(A=>FAS(11), B=>FAC(40), Cin=>FAC(41), Sum=>FAS(93), Cout=>FAC(93));
fa94: Full_Adder port map(A=>FAC(42), B=>FAC(43), Cin=>FAS(44), Sum=>FAS(94), Cout=>FAC(94));
fa95: Full_Adder port map(A=>FAS(45), B=>FAS(46), Cin=>FAS(47), Sum=>FAS(95), Cout=>FAC(95));
fa96: Full_Adder port map(A=>FAC(11), B=>FAC(44), Cin=>FAC(45), Sum=>FAS(96), Cout=>FAC(96));
fa97: Full_Adder port map(A=>FAC(46), B=>FAC(47), Cin=>FAS(48), Sum=>FAS(97), Cout=>FAC(97));
fa98: Full_Adder port map(A=>FAS(49), B=>FAS(50), Cin=>FAS(51), Sum=>FAS(98), Cout=>FAC(98));
fa99: Full_Adder port map(A=>FAS(14), B=>FAC(48), Cin=>FAC(49), Sum=>FAS(99), Cout=>FAC(99));
fa100: Full_Adder port map(A=>FAC(50), B=>FAC(51), Cin=>FAS(52), Sum=>FAS(100), Cout=>FAC(100));
fa101: Full_Adder port map(A=>FAS(53), B=>FAS(54), Cin=>FAS(55), Sum=>FAS(101), Cout=>FAC(101));
fa102: Full_Adder port map(A=>FAC(14), B=>FAC(52), Cin=>FAC(53), Sum=>FAS(102), Cout=>FAC(102));
fa103: Full_Adder port map(A=>FAC(54), B=>FAC(55), Cin=>FAS(56), Sum=>FAS(103), Cout=>FAC(103));
fa104: Full_Adder port map(A=>FAS(57), B=>FAS(58), Cin=>FAS(59), Sum=>FAS(104), Cout=>FAC(104));
fa105: Full_Adder port map(A=>L14(7), B=>L15(6), Cin=>FAC(56), Sum=>FAS(105), Cout=>FAC(105));
fa106: Full_Adder port map(A=>FAC(57), B=>FAC(58), Cin=>FAS(59), Sum=>FAS(106), Cout=>FAC(106));
fa107: Full_Adder port map(A=>FAS(60), B=>FAS(61), Cin=>FAS(62), Sum=>FAS(107), Cout=>FAC(107));
fa108: Full_Adder port map(A=>L12(10), B=>L13(9), Cin=>L14(8), Sum=>FAS(108), Cout=>FAC(108));
fa109: Full_Adder port map(A=>L15(7), B=>FAC(60), Cin=>FAC(61), Sum=>FAS(109), Cout=>FAC(109));
fa110: Full_Adder port map(A=>FAC(62), B=>FAS(63), Cin=>FAS(64), Sum=>FAS(110), Cout=>FAC(110));
fa111: Full_Adder port map(A=>L10(13), B=>L11(12), Cin=>L12(11), Sum=>FAS(111), Cout=>FAC(111));
fa112: Full_Adder port map(A=>L13(10), B=>L14(9), Cin=>L15(8), Sum=>FAS(112), Cout=>FAC(112));
fa113: Full_Adder port map(A=>FAC(63), B=>FAS(64), Cin=>FAS(65), Sum=>FAS(113), Cout=>FAC(113));
fa114: Full_Adder port map(A=>mac(24), B=>L9(15), Cin=>L10(14), Sum=>FAS(114), Cout=>FAC(114));
fa115: Full_Adder port map(A=>L11(13), B=>L12(12), Cin=>L13(11), Sum=>FAS(115), Cout=>FAC(115));
fa116: Full_Adder port map(A=>L14(10), B=>L15(9), Cin=>FAC(65), Sum=>FAS(116), Cout=>FAC(116));
fa117: Full_Adder port map(A=>mac(25), B=>L10(15), Cin=>L11(14), Sum=>FAS(117), Cout=>FAC(117));
fa118: Full_Adder port map(A=>L12(13), B=>L13(12), Cin=>L14(11), Sum=>FAS(118), Cout=>FAC(118));
fa119: Full_Adder port map(A=>mac(26), B=>L11(15), Cin=>L12(14), Sum=>FAS(119), Cout=>FAC(119));
--Third Reduction ends here
-----------------------------------------
ha12: Half_Adder port map(A=>mac(3), B=>L0(3), Sum=>HAS(12), Cout=>HAC(12));
ha13: Half_Adder port map(A=>mac(4), B=>L0(4), Sum=>HAS(13), Cout=>HAC(13));
fa120: Full_Adder port map(A=>L1(3), B=>L2(2), Cin=>L3(1), Sum=>FAS(120), Cout=>FAC(120));
fa121: Full_Adder port map(A=>L1(4), B=>L2(3), Cin=>L3(2), Sum=>FAS(121), Cout=>FAC(121));
fa122: Full_Adder port map(A=>L4(1), B=>L5(0), Cin=>HAS(7), Sum=>FAS(122), Cout=>FAC(122));
fa123: Full_Adder port map(A=>L4(2), B=>L5(1), Cin=>L6(0), Sum=>FAS(123), Cout=>FAC(123));
fa124: Full_Adder port map(A=>HAC(7), B=>HAS(8), Cin=>FAS(66), Sum=>FAS(124), Cout=>FAC(124));
fa125: Full_Adder port map(A=>L7(0), B=>HAC(8), Cin=>FAC(66), Sum=>FAS(125), Cout=>FAC(125));
fa126: Full_Adder port map(A=>HAS(9), B=>FAS(67), Cin=>FAS(68), Sum=>FAS(126), Cout=>FAC(126));
fa127: Full_Adder port map(A=>HAC(9), B=>FAC(67), Cin=>FAC(68), Sum=>FAS(127), Cout=>FAC(127));
fa128: Full_Adder port map(A=>FAS(69), B=>FAS(70), Cin=>FAS(71), Sum=>FAS(128), Cout=>FAC(128));
fa129: Full_Adder port map(A=>FAC(69), B=>FAC(70), Cin=>FAC(71), Sum=>FAS(129), Cout=>FAC(129));
fa130: Full_Adder port map(A=>FAS(16), B=>FAS(72), Cin=>FAS(73), Sum=>FAS(130), Cout=>FAC(130));
fa131: Full_Adder port map(A=>FAC(16), B=>FAC(72), Cin=>FAC(73), Sum=>FAS(131), Cout=>FAC(131));
fa132: Full_Adder port map(A=>FAS(19), B=>FAS(23), Cin=>FAS(74), Sum=>FAS(132), Cout=>FAC(132));
fa133: Full_Adder port map(A=>FAC(19), B=>FAC(23), Cin=>FAC(74), Sum=>FAS(133), Cout=>FAC(133));
fa134: Full_Adder port map(A=>FAS(75), B=>FAS(76), Cin=>FAS(77), Sum=>FAS(134), Cout=>FAC(134));
fa135: Full_Adder port map(A=>FAS(78), B=>FAS(79), Cin=>FAS(80), Sum=>FAS(135), Cout=>FAC(135));
fa136: Full_Adder port map(A=>FAC(75), B=>FAC(76), Cin=>FAC(77), Sum=>FAS(136), Cout=>FAC(136));
fa137: Full_Adder port map(A=>FAC(78), B=>FAC(79), Cin=>FAC(80), Sum=>FAS(137), Cout=>FAC(137));
fa138: Full_Adder port map(A=>FAS(81), B=>FAS(82), Cin=>FAS(83), Sum=>FAS(138), Cout=>FAC(138));
fa139: Full_Adder port map(A=>FAC(81), B=>FAC(82), Cin=>FAC(83), Sum=>FAS(139), Cout=>FAC(139));
fa140: Full_Adder port map(A=>FAS(84), B=>FAS(85), Cin=>FAS(86), Sum=>FAS(140), Cout=>FAC(140));
fa141: Full_Adder port map(A=>FAC(84), B=>FAC(85), Cin=>FAC(86), Sum=>FAS(141), Cout=>FAC(141));
fa142: Full_Adder port map(A=>FAS(87), B=>FAS(88), Cin=>FAS(89), Sum=>FAS(142), Cout=>FAC(142));
fa143: Full_Adder port map(A=>FAC(87), B=>FAC(88), Cin=>FAC(89), Sum=>FAS(143), Cout=>FAC(143));
fa144: Full_Adder port map(A=>FAS(90), B=>FAS(91), Cin=>FAS(92), Sum=>FAS(144), Cout=>FAC(144));
fa145: Full_Adder port map(A=>FAC(90), B=>FAC(91), Cin=>FAC(92), Sum=>FAS(145), Cout=>FAC(145));
fa146: Full_Adder port map(A=>FAS(93), B=>FAS(94), Cin=>FAS(95), Sum=>FAS(146), Cout=>FAC(146));
fa147: Full_Adder port map(A=>FAC(93), B=>FAC(94), Cin=>FAC(95), Sum=>FAS(147), Cout=>FAC(147));
fa148: Full_Adder port map(A=>FAS(96), B=>FAS(97), Cin=>FAS(98), Sum=>FAS(148), Cout=>FAC(148));
fa149: Full_Adder port map(A=>FAC(96), B=>FAC(97), Cin=>FAC(98), Sum=>FAS(149), Cout=>FAC(149));
fa150: Full_Adder port map(A=>FAS(99), B=>FAS(100), Cin=>FAS(101), Sum=>FAS(150), Cout=>FAC(150));
fa151: Full_Adder port map(A=>FAC(99), B=>FAC(100), Cin=>FAC(101), Sum=>FAS(151), Cout=>FAC(151));
fa152: Full_Adder port map(A=>FAS(102), B=>FAS(103), Cin=>FAS(104), Sum=>FAS(152), Cout=>FAC(152));
fa153: Full_Adder port map(A=>FAC(102), B=>FAC(103), Cin=>FAC(104), Sum=>FAS(153), Cout=>FAC(153));
fa154: Full_Adder port map(A=>FAS(105), B=>FAS(106), Cin=>FAS(107), Sum=>FAS(154), Cout=>FAC(154));
fa155: Full_Adder port map(A=>FAC(105), B=>FAC(106), Cin=>FAC(107), Sum=>FAS(155), Cout=>FAC(155));
fa156: Full_Adder port map(A=>FAS(108), B=>FAS(109), Cin=>FAS(110), Sum=>FAS(156), Cout=>FAC(156));
fa157: Full_Adder port map(A=>FAC(108), B=>FAC(109), Cin=>FAC(110), Sum=>FAS(157), Cout=>FAC(157));
fa158: Full_Adder port map(A=>FAS(111), B=>FAS(112), Cin=>FAS(113), Sum=>FAS(158), Cout=>FAC(158));
fa159: Full_Adder port map(A=>FAC(111), B=>FAC(112), Cin=>FAC(113), Sum=>FAS(159), Cout=>FAC(159));
fa160: Full_Adder port map(A=>FAS(114), B=>FAS(115), Cin=>FAS(116), Sum=>FAS(160), Cout=>FAC(160));
fa161: Full_Adder port map(A=>L15(10), B=>FAC(114), Cin=>FAC(115), Sum=>FAS(161), Cout=>FAC(161));
fa162: Full_Adder port map(A=>FAC(116), B=>FAS(117), Cin=>FAS(118), Sum=>FAS(162), Cout=>FAC(162));
fa163: Full_Adder port map(A=>L13(13), B=>L14(12), Cin=>L15(11), Sum=>FAS(163), Cout=>FAC(163));
fa164: Full_Adder port map(A=>FAC(117), B=>FAC(118), Cin=>FAS(119), Sum=>FAS(164), Cout=>FAC(164));
fa165: Full_Adder port map(A=>mac(27), B=>L12(15), Cin=>L13(14), Sum=>FAS(165), Cout=>FAC(165));
fa166: Full_Adder port map(A=>L14(13), B=>L15(12), Cin=>FAC(119), Sum=>FAS(166), Cout=>FAC(166));
fa167: Full_Adder port map(A=>mac(28), B=>L13(15), Cin=>L14(14), Sum=>FAS(167), Cout=>FAC(167));
--Fourth Reduction ends here
-----------------------------------------
ha14: Half_Adder port map(A=>mac(2), B=>L0(2), Sum=>HAS(14), Cout=>HAC(14));
fa168: Full_Adder port map(A=>L1(2), B=>L2(1), Cin=>L3(0), Sum=>FAS(168), Cout=>FAC(168));
fa169: Full_Adder port map(A=>L4(0), B=>HAC(12), Cin=>HAS(13), Sum=>FAS(169), Cout=>FAC(169));
fa170: Full_Adder port map(A=>HAC(13), B=>FAC(120), Cin=>FAS(121), Sum=>FAS(170), Cout=>FAC(170));
fa171: Full_Adder port map(A=>FAS(12), B=>FAS(124), Cin=>FAC(121), Sum=>FAS(171), Cout=>FAC(171));
fa172: Full_Adder port map(A=>FAC(123), B=>FAC(124), Cin=>FAS(125), Sum=>FAS(172), Cout=>FAC(172));
fa173: Full_Adder port map(A=>FAC(125), B=>FAC(126), Cin=>FAS(127), Sum=>FAS(173), Cout=>FAC(173));
fa174: Full_Adder port map(A=>FAC(127), B=>FAC(128), Cin=>FAS(129), Sum=>FAS(174), Cout=>FAC(174));
fa175: Full_Adder port map(A=>FAC(129), B=>FAC(130), Cin=>FAS(131), Sum=>FAS(175), Cout=>FAC(175));
fa176: Full_Adder port map(A=>FAC(131), B=>FAC(132), Cin=>FAS(133), Sum=>FAS(176), Cout=>FAC(176));
fa177: Full_Adder port map(A=>FAC(133), B=>FAC(134), Cin=>FAS(135), Sum=>FAS(177), Cout=>FAC(177));
fa178: Full_Adder port map(A=>FAC(135), B=>FAC(136), Cin=>FAS(137), Sum=>FAS(178), Cout=>FAC(178));
fa179: Full_Adder port map(A=>FAC(137), B=>FAC(138), Cin=>FAS(139), Sum=>FAS(179), Cout=>FAC(179));
fa180: Full_Adder port map(A=>FAC(139), B=>FAC(140), Cin=>FAS(141), Sum=>FAS(180), Cout=>FAC(180));
fa181: Full_Adder port map(A=>FAC(141), B=>FAC(142), Cin=>FAS(143), Sum=>FAS(181), Cout=>FAC(181));
fa182: Full_Adder port map(A=>FAC(143), B=>FAC(144), Cin=>FAS(145), Sum=>FAS(182), Cout=>FAC(182));
fa183: Full_Adder port map(A=>FAC(145), B=>FAC(146), Cin=>FAS(147), Sum=>FAS(183), Cout=>FAC(183));
fa184: Full_Adder port map(A=>FAC(147), B=>FAC(148), Cin=>FAS(149), Sum=>FAS(184), Cout=>FAC(184));
fa185: Full_Adder port map(A=>FAC(149), B=>FAC(150), Cin=>FAS(151), Sum=>FAS(185), Cout=>FAC(185));
fa186: Full_Adder port map(A=>FAC(151), B=>FAC(152), Cin=>FAS(153), Sum=>FAS(186), Cout=>FAC(186));
fa187: Full_Adder port map(A=>FAC(153), B=>FAC(154), Cin=>FAS(155), Sum=>FAS(187), Cout=>FAC(187));
fa188: Full_Adder port map(A=>FAC(155), B=>FAC(156), Cin=>FAS(157), Sum=>FAS(188), Cout=>FAC(188));
fa189: Full_Adder port map(A=>FAC(157), B=>FAC(158), Cin=>FAS(159), Sum=>FAS(189), Cout=>FAC(189));
fa190: Full_Adder port map(A=>FAC(159), B=>FAC(160), Cin=>FAS(161), Sum=>FAS(190), Cout=>FAC(190));
fa191: Full_Adder port map(A=>FAC(161), B=>FAC(162), Cin=>FAS(163), Sum=>FAS(191), Cout=>FAC(191));
fa192: Full_Adder port map(A=>FAC(163), B=>FAC(164), Cin=>FAS(165), Sum=>FAS(192), Cout=>FAC(192));
fa193: Full_Adder port map(A=>L15(13), B=>FAC(165), Cin=>FAC(166), Sum=>FAS(193), Cout=>FAC(193));
fa194: Full_Adder port map(A=>mac(29), B=>L14(15), Cin=>L15(14), Sum=>FAS(194), Cout=>FAC(194));
--Fifth Reduction ends here
-----------------------------------------
ha15: Half_Adder port map(A=>mac(1), B=>L0(1), Sum=>HAS(15), Cout=>HAC(15));
fa195: Full_Adder port map(A=>L1(1), B=>L2(0), Cin=>HAS(14), Sum=>FAS(195), Cout=>FAC(195));
fa196: Full_Adder port map(A=>HAS(12), B=>HAC(14), Cin=>FAS(168), Sum=>FAS(196), Cout=>FAC(196));
fa197: Full_Adder port map(A=>FAS(120), B=>FAC(168), Cin=>FAS(169), Sum=>FAS(197), Cout=>FAC(197));
fa198: Full_Adder port map(A=>FAS(122), B=>FAC(169), Cin=>FAS(170), Sum=>FAS(198), Cout=>FAC(198));
fa199: Full_Adder port map(A=>FAC(170), B=>FAS(171), Cin=>FAC(122), Sum=>FAS(199), Cout=>FAC(199));
fa200: Full_Adder port map(A=>FAS(126), B=>FAC(171), Cin=>FAS(172), Sum=>FAS(200), Cout=>FAC(200));
fa201: Full_Adder port map(A=>FAS(128), B=>FAS(173), Cin=>FAC(172), Sum=>FAS(201), Cout=>FAC(201));
fa202: Full_Adder port map(A=>FAS(130), B=>FAC(173), Cin=>FAS(174), Sum=>FAS(202), Cout=>FAC(202));
fa203: Full_Adder port map(A=>FAC(174), B=>FAS(175), Cin=>FAS(132), Sum=>FAS(203), Cout=>FAC(203));
fa204: Full_Adder port map(A=>FAC(175), B=>FAS(176), Cin=>FAS(134), Sum=>FAS(204), Cout=>FAC(204));
fa205: Full_Adder port map(A=>FAC(176), B=>FAS(177), Cin=>FAS(136), Sum=>FAS(205), Cout=>FAC(205));
fa206: Full_Adder port map(A=>FAC(177), B=>FAS(178), Cin=>FAS(138), Sum=>FAS(206), Cout=>FAC(206));
fa207: Full_Adder port map(A=>FAC(178), B=>FAS(179), Cin=>FAS(140), Sum=>FAS(207), Cout=>FAC(207));
fa208: Full_Adder port map(A=>FAC(179), B=>FAS(180), Cin=>FAS(142), Sum=>FAS(208), Cout=>FAC(208));
fa209: Full_Adder port map(A=>FAC(180), B=>FAS(181), Cin=>FAS(144), Sum=>FAS(209), Cout=>FAC(209));
fa210: Full_Adder port map(A=>FAC(181), B=>FAS(182), Cin=>FAS(146), Sum=>FAS(210), Cout=>FAC(210));
fa211: Full_Adder port map(A=>FAC(182), B=>FAS(183), Cin=>FAS(148), Sum=>FAS(211), Cout=>FAC(211));
fa212: Full_Adder port map(A=>FAC(183), B=>FAS(184), Cin=>FAS(150), Sum=>FAS(212), Cout=>FAC(212));
fa213: Full_Adder port map(A=>FAC(184), B=>FAS(185), Cin=>FAS(152), Sum=>FAS(213), Cout=>FAC(213));
fa214: Full_Adder port map(A=>FAC(185), B=>FAS(186), Cin=>FAS(154), Sum=>FAS(214), Cout=>FAC(214));
fa215: Full_Adder port map(A=>FAC(186), B=>FAS(187), Cin=>FAS(156), Sum=>FAS(215), Cout=>FAC(215));
fa216: Full_Adder port map(A=>FAC(187), B=>FAS(188), Cin=>FAS(158), Sum=>FAS(216), Cout=>FAC(216));
fa217: Full_Adder port map(A=>FAC(188), B=>FAS(189), Cin=>FAS(160), Sum=>FAS(217), Cout=>FAC(217));
fa218: Full_Adder port map(A=>FAC(189), B=>FAS(190), Cin=>FAS(162), Sum=>FAS(218), Cout=>FAC(218));
fa219: Full_Adder port map(A=>FAC(190), B=>FAS(191), Cin=>FAS(164), Sum=>FAS(219), Cout=>FAC(219));
fa220: Full_Adder port map(A=>FAC(191), B=>FAS(192), Cin=>FAS(166), Sum=>FAS(220), Cout=>FAC(220));
fa221: Full_Adder port map(A=>FAC(192), B=>FAS(193), Cin=>FAS(167), Sum=>FAS(221), Cout=>FAC(221));
fa222: Full_Adder port map(A=>FAC(193), B=>FAS(194), Cin=>FAC(167), Sum=>FAS(222), Cout=>FAC(222));
fa223: Full_Adder port map(A=>mac(30), B=>L15(15), Cin=>FAC(194), Sum=>FAS(223), Cout=>FAC(223));
--Sixth Reduction ends here
-----------------------------------------
in1(0)<=mac(0);
in1(1)<=L1(0);
in1(2)<=HAC(15);
in1(3)<=FAC(195);

loop11:for i in 4 to 31 generate
in1(i)<=FAC(192+i);
end generate;

in2(0)<=L0(0);
in2(1)<=HAS(15);
in2(2)<=FAS(195);

loop122:for i in 3 to 30 generate
in2(i)<=FAS(193+i);
end generate;

in2(31)<= '0';

bk1: brentkung port map(a=>in1,b=>in2,cin=>'0',s=>sum1,cout=>c_out);
res <= sum1;
cout <= c_out;



end struct;