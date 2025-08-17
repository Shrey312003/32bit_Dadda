
library IEEE;
use IEEE.std_logic_1164.all;

entity brentkung is
    port(
        a,b: in std_logic_vector(31 downto 0);
        s: out std_logic_vector(31 downto 0);
        cout: out std_logic;
        cin: in std_logic
    );
end entity;

architecture behave of brentkung is
    
        --level 0 signals 
        signal p0_i, g0_i: std_logic_vector(31 downto 0);
       
       
        -- right sub tree --
		  
		  --level 1 signals
		  signal p1_15_14, g1_15_14 :std_logic;
		  signal p1_13_12, g1_13_12 :std_logic;
		  signal p1_11_10, g1_11_10 :std_logic;
		  signal p1_9_8, g1_9_8     :std_logic;
		  signal p1_7_6, g1_7_6     :std_logic;
		  signal p1_5_4, g1_5_4     :std_logic;
		  signal p1_3_2, g1_3_2     :std_logic;
		  signal p1_1_0, g1_1_0     :std_logic;
		  
		  --level 2 signals
		  
		  signal p2_15_12, g2_15_12 :std_logic;
		  signal p2_11_8, g2_11_8   :std_logic;
		  signal p2_7_4, g2_7_4     :std_logic;
		  signal p2_3_0, g2_3_0     :std_logic;
		  
		  --level 3 signals
		  
		  signal p3_15_8, g3_15_8: std_logic;
		  signal p3_7_0 , g3_7_0 :std_logic;
        
		  --level 4 signal 
		  
		  signal p4_15_0 , g4_15_0 :std_logic;
		  
		  ------------------------------------------------------------------------
		  
		  -- left sub tree --
		  
		  --level 1 signals
		  signal p1_31_30, g1_31_30 :std_logic;
		  signal p1_29_28, g1_29_28 :std_logic;
		  signal p1_27_26, g1_27_26 :std_logic;
		  signal p1_25_24, g1_25_24 :std_logic;
		  signal p1_23_22, g1_23_22 :std_logic;
		  signal p1_21_20, g1_21_20 :std_logic;
		  signal p1_19_18, g1_19_18 :std_logic;
		  signal p1_17_16, g1_17_16 :std_logic;
		  
		  --level 2 signals
		  
		  signal p2_31_28, g2_31_28 :std_logic;
		  signal p2_27_24, g2_27_24 :std_logic;
		  signal p2_23_20, g2_23_20 :std_logic;
		  signal p2_19_16, g2_19_16 :std_logic;
		  
		  --level 3 signals
		  
		  signal p3_31_24, g3_31_24 :std_logic;
		  signal p3_23_16 , g3_23_16: std_logic;
        
		  --level 4 signal 
		  
		  signal p4_31_16 , g4_31_16 :std_logic;
        
		  ------------------------------------------------------------------
		  
		  --level 5 signal 
		  
		  signal p5_31_0, g5_31_0 :std_logic;
		  
        --carry bits--
        signal c: std_logic_vector(32 downto 0);
		  
		  -------------------------------------------------------------------

    -- component declarations --
    component andgate is
        port (A, B: in std_logic;
        prod: out std_logic);
    end component;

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

begin
    --generate p0_i signals --
    xor_gates: for i in 0 to 31 generate
        xor_i: xorgate port map(a => a(i), b => b(i), uneq => p0_i(i));
    end generate xor_gates;

    --generate g0_i signals --
    and_gates: for i in 1 to 31 generate
        and_i: andgate port map(a => a(i), b => b(i), prod => g0_i(i));
    end generate and_gates;

    --generate g0_0 using Cin_map_G
    Cin_map_G_1: Cin_map_G port map(a => a(0), b => b(0), cin => cin, bit0_g => g0_i(0));

    
    --generate g1 by using G1_u_l = G0_u + P0_u . G0_l --
    abc_1: abcgate port map(a => g0_i(1), b => p0_i(1), c => g0_i(0), abc => g1_1_0);
    abc_2: abcgate port map(a => g0_i(3), b => p0_i(3), c => g0_i(2), abc => g1_3_2);
    abc_3: abcgate port map(a => g0_i(5), b => p0_i(5), c => g0_i(4), abc => g1_5_4);
    abc_4: abcgate port map(a => g0_i(7), b => p0_i(7), c => g0_i(6), abc => g1_7_6);
    abc_5: abcgate port map(a => g0_i(9), b => p0_i(9), c => g0_i(8), abc => g1_9_8);
	 abc_6: abcgate port map(a => g0_i(11), b => p0_i(11), c => g0_i(10), abc => g1_11_10);
    abc_7: abcgate port map(a => g0_i(13), b => p0_i(13), c => g0_i(12), abc => g1_13_12);
    abc_8: abcgate port map(a => g0_i(15), b => p0_i(15), c => g0_i(14), abc => g1_15_14);
    abc_9: abcgate port map(a => g0_i(17), b => p0_i(17), c => g0_i(16), abc => g1_17_16);
    abc_10: abcgate port map(a => g0_i(19), b => p0_i(19), c => g0_i(18), abc => g1_19_18);
    abc_11: abcgate port map(a => g0_i(21), b => p0_i(21), c => g0_i(20), abc => g1_21_20);
    abc_12: abcgate port map(a => g0_i(23), b => p0_i(23), c => g0_i(22), abc => g1_23_22);
    abc_13: abcgate port map(a => g0_i(25), b => p0_i(25), c => g0_i(24), abc => g1_25_24);
    abc_14: abcgate port map(a => g0_i(27), b => p0_i(27), c => g0_i(26), abc => g1_27_26);
    abc_15: abcgate port map(a => g0_i(29), b => p0_i(29), c => g0_i(28), abc => g1_29_28);
    abc_16: abcgate port map(a => g0_i(31), b => p0_i(31), c => g0_i(30), abc => g1_31_30);
    
    --generate p1 using p1_u_l = pu . p_l -- 
    and_1:  andgate port map(a =>p0_i(0),  b=>p0_i(1),  prod=>p1_1_0);
    and_2:  andgate port map(a =>p0_i(2),  b=>p0_i(3),  prod=>p1_3_2);
    and_3:  andgate port map(a =>p0_i(4),  b=>p0_i(5),  prod=>p1_5_4);
    and_4:  andgate port map(a =>p0_i(6),  b=>p0_i(7),  prod=>p1_7_6);
    and_5:  andgate port map(a =>p0_i(8),  b=>p0_i(9),  prod=>p1_9_8);
    and_6:  andgate port map(a =>p0_i(10), b=>p0_i(11), prod=>p1_11_10);
    and_7:  andgate port map(a =>p0_i(12), b=>p0_i(13), prod=>p1_13_12);
    and_8:  andgate port map(a =>p0_i(14), b=>p0_i(15), prod=>p1_15_14);
    and_9:  andgate port map(a =>p0_i(16), b=>p0_i(17), prod=>p1_17_16);
    and_10: andgate port map(a =>p0_i(18), b=>p0_i(19), prod=>p1_19_18);
    and_11: andgate port map(a =>p0_i(20), b=>p0_i(21), prod=>p1_21_20);
    and_12: andgate port map(a =>p0_i(22), b=>p0_i(23), prod=>p1_23_22);
    and_13: andgate port map(a =>p0_i(24), b=>p0_i(25), prod=>p1_25_24);
    and_14: andgate port map(a =>p0_i(26), b=>p0_i(27), prod=>p1_27_26);
    and_15: andgate port map(a =>p0_i(28), b=>p0_i(29), prod=>p1_29_28);
    and_16: andgate port map(a =>p0_i(30), b=>p0_i(31), prod=>p1_31_30);

    

    --generate p2, g2 signals --
    abc_17: abcgate port map(a => g1_31_30, b => p1_31_30, c => g1_29_28, abc => g2_31_28);
    abc_18: abcgate port map(a => g1_27_26, b => p1_27_26, c => g1_25_24, abc => g2_27_24);
    abc_19: abcgate port map(a => g1_23_22, b => p1_23_22, c => g1_21_20, abc => g2_23_20);
    abc_20: abcgate port map(a => g1_19_18, b => p1_19_18, c => g1_17_16, abc => g2_19_16);
    abc_21: abcgate port map(a => g1_15_14, b => p1_15_14, c => g1_13_12, abc => g2_15_12);
    abc_22: abcgate port map(a => g1_11_10, b => p1_11_10, c => g1_9_8, abc => g2_11_8);
    abc_23: abcgate port map(a => g1_7_6,   b => p1_7_6,   c => g1_5_4, abc => g2_7_4);
    abc_24: abcgate port map(a => g1_3_2,   b => p1_3_2,   c => g1_1_0, abc => g2_3_0);
    
    and_17: andgate port map(a =>p1_31_30, b=>p1_29_28, prod=>p2_31_28);
    and_18: andgate port map(a =>p1_27_26, b=>p1_25_24, prod=>p2_27_24);
    and_19: andgate port map(a =>p1_23_22, b=>p1_21_20, prod=>p2_23_20);
    and_20: andgate port map(a =>p1_19_18, b=>p1_17_16, prod=>p2_19_16);
    and_21: andgate port map(a =>p1_15_14, b=>p1_13_12, prod=>p2_15_12);
    and_22: andgate port map(a =>p1_11_10, b=>p1_9_8, prod=>p2_11_8);
    and_23: andgate port map(a =>p1_7_6, b=>p1_5_4, prod=>p2_7_4);
    and_24: andgate port map(a =>p1_3_2, b=>p1_1_0, prod=>p2_3_0);
   
    --generate p3, g3 signals --
    abc_25: abcgate port map(a => g2_31_28, b => p2_31_28, c => g2_27_24, abc => g3_31_24);
    abc_26: abcgate port map(a => g2_23_20, b => p2_23_20, c => g2_19_16, abc => g3_23_16);
    abc_27: abcgate port map(a => g2_15_12, b => p2_15_12, c => g2_11_8, abc => g3_15_8);
    abc_28: abcgate port map(a => g2_7_4,   b => p2_7_4,   c => g2_3_0,  abc => g3_7_0);
 
    
    and_25: andgate port map(a =>p2_31_28, b=>p2_27_24, prod=>p3_31_24);
    and_26: andgate port map(a =>p2_23_20, b=>p2_19_16, prod=>p3_23_16);
    and_27: andgate port map(a =>p2_15_12, b=>p2_11_8,  prod=>p3_15_8);
    and_28: andgate port map(a =>p2_7_4,   b=>p2_3_0,   prod=>p3_7_0);
   

    --generate g4, p4 signals --
    abc_29: abcgate port map(a => g3_31_24, b => p3_31_24, c => g3_23_16, abc => g4_31_16);
    abc_30: abcgate port map(a => g3_15_8, b => p3_15_8, c => g3_7_0, abc => g4_15_0);

    and_31: andgate port map(a => p3_31_24, b => p3_23_16, prod=>p4_31_16);
    and_32: andgate port map(a => p3_15_8, b => p3_7_0, prod=>p4_15_0);

    --generate g5,p5 signals --
    abc_33: abcgate port map(a => g4_31_16, b => p4_31_16, c => g4_15_0, abc => g5_31_0);
    and_34: andgate port map(a => p4_31_16, b => p4_15_0, prod=>p5_31_0);

    --generate carry signals using Cnext = G u + Pu.Cprev --

    --time = 1 -- 
    c(1) <= g0_i(0);

    --time = 2 --
    c(2) <= g1_1_0;

    --time = 3 ---

    c(4) <= g2_3_0;
    abc_c3: abcgate port map(b => p0_i(2), a=>g0_i(2), c=>c(2), abc => c(3));

    --time = 4 -- 

    c(8) <= g3_7_0;
    abc_c5: abcgate port map(b => p0_i(4), a=>g0_i(4), c=>c(4), abc => c(5));
    abc_c6: abcgate port map(b => p1_5_4, a=>g1_5_4, c=>c(4), abc => c(6));

    --Time = 5--

    c(16) <= g4_15_0;

    abc_c7: abcgate port map(b => p0_i(6), a=>g0_i(6), c=>c(6), abc => c(7));
    abc_c9: abcgate port map(b => p0_i(8), a=>g0_i(8), c=>c(8), abc => c(9));
    abc_c10: abcgate port map(b => p1_9_8, a=>g1_9_8, c=>c(8), abc => c(10));
    abc_c12: abcgate port map(b => p2_11_8, a=>g2_11_8, c=>c(8), abc => c(12));

    --Time = 6--
    cout <= g5_31_0;
    c(32) <= g5_31_0;

    abc_c11: abcgate port map(b => p0_i(10), a=>g0_i(10), c=>c(10), abc => c(11));
    abc_c13: abcgate port map(b => p0_i(12), a=>g0_i(12), c=>c(12), abc => c(13));
    abc_c14: abcgate port map(b => p1_13_12, a=>g1_13_12, c=>c(12), abc => c(14));
    abc_c17: abcgate port map(b => p0_i(16), a=>g0_i(16), c=>c(16), abc => c(17));
    abc_c18: abcgate port map(b => p1_17_16, a=>g1_17_16, c=>c(16), abc => c(18));
    abc_c20: abcgate port map(b => p2_19_16, a=>g2_19_16, c=>c(16), abc => c(20));
    abc_c24: abcgate port map(b => p3_23_16, a=>g3_23_16, c=>c(16), abc => c(24));

    --Time = 7--

    abc_c15: abcgate port map(b => p0_i(14), a=>g0_i(14), c=>c(14), abc => c(15));
    abc_c19: abcgate port map(b => p0_i(18), a=>g0_i(18), c=>c(18), abc => c(19));
    abc_c21: abcgate port map(b => p0_i(20), a=>g0_i(20), c=>c(20), abc => c(21));
    abc_c22: abcgate port map(b => p1_21_20, a=>g1_21_20, c=>c(20), abc => c(22));
    abc_c25: abcgate port map(b => p0_i(24), a=>g0_i(24), c=>c(24), abc => c(25));
    abc_c26: abcgate port map(b => p1_25_24, a=>g1_25_24, c=>c(24), abc => c(26));
    abc_c28: abcgate port map(b => p2_27_24, a=>g2_27_24, c=>c(24), abc => c(28));

    --time = 8 --

    abc_c23: abcgate port map(b => p0_i(22), a=>g0_i(22), c=>c(22), abc => c(23));
    abc_c27: abcgate port map(b => p0_i(26), a=>g0_i(26), c=>c(26), abc => c(27));
    abc_c29: abcgate port map(b => p0_i(28), a=>g0_i(28), c=>c(28), abc => c(29));
    abc_c30: abcgate port map(b => p1_29_28, a=>g1_29_28, c=>c(28), abc => c(30));

    --time = 9 --

    abc_c31: abcgate port map(b => p0_i(30), a=>g0_i(30), c=>c(30), abc => c(31));
    

    --sum signals--
    sumxors: for i in 0 to 31 generate
        sum_xor_i: xorgate port map(a => p0_i(i), b => c(i), uneq => s(i));
    end generate sumxors;

    --carry out and carry in--
    c(0) <= cin;
end behave;