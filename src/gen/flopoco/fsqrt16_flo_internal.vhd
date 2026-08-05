--------------------------------------------------------------------------------
--                            fsqrt16_flo_internal
--                               (FPSqrt_5_10)
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: 
--------------------------------------------------------------------------------
-- Pipeline depth: 8 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X
-- Output signals: R
--  approx. input signal timings: X: (c0, 0.000000ns)
--  approx. output signal timings: R: (c8, 0.170000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity fsqrt16_flo_internal is
    port (clk : in std_logic;
          X : in  std_logic_vector(5+10+2 downto 0);
          R : out  std_logic_vector(5+10+2 downto 0)   );
end entity;

architecture arch of fsqrt16_flo_internal is
signal fracX :  std_logic_vector(9 downto 0);
   -- timing of fracX: (c0, 0.000000ns)
signal eRn0 :  std_logic_vector(4 downto 0);
   -- timing of eRn0: (c0, 0.000000ns)
signal xsX :  std_logic_vector(2 downto 0);
   -- timing of xsX: (c0, 0.000000ns)
signal eRn1, eRn1_d1, eRn1_d2, eRn1_d3, eRn1_d4, eRn1_d5, eRn1_d6, eRn1_d7, eRn1_d8 :  std_logic_vector(4 downto 0);
   -- timing of eRn1: (c0, 0.000000ns)
signal d0 :  std_logic;
   -- timing of d0: (c0, 0.000000ns)
signal S0 :  std_logic_vector(0 downto 0);
   -- timing of S0: (c0, 0.000000ns)
signal R0 :  std_logic_vector(12 downto 0);
   -- timing of R0: (c0, 0.050000ns)
signal R0s :  std_logic_vector(13 downto 0);
   -- timing of R0s: (c0, 0.050000ns)
signal R0s_h :  std_logic_vector(3 downto 0);
   -- timing of R0s_h: (c0, 0.050000ns)
signal R0s_l :  std_logic_vector(9 downto 0);
   -- timing of R0s_l: (c0, 0.050000ns)
signal T1 :  std_logic_vector(3 downto 0);
   -- timing of T1: (c0, 1.080000ns)
signal d1 :  std_logic;
   -- timing of d1: (c0, 1.080000ns)
signal S1, S1_d1 :  std_logic_vector(1 downto 0);
   -- timing of S1: (c0, 1.080000ns)
signal R1_h :  std_logic_vector(2 downto 0);
   -- timing of R1_h: (c0, 1.630000ns)
signal R1 :  std_logic_vector(12 downto 0);
   -- timing of R1: (c0, 1.630000ns)
signal R1s :  std_logic_vector(13 downto 0);
   -- timing of R1s: (c0, 1.630000ns)
signal R1s_h, R1s_h_d1 :  std_logic_vector(4 downto 0);
   -- timing of R1s_h: (c0, 1.630000ns)
signal R1s_l, R1s_l_d1 :  std_logic_vector(8 downto 0);
   -- timing of R1s_l: (c0, 1.630000ns)
signal T2 :  std_logic_vector(4 downto 0);
   -- timing of T2: (c1, 0.370000ns)
signal d2 :  std_logic;
   -- timing of d2: (c1, 0.370000ns)
signal S2 :  std_logic_vector(2 downto 0);
   -- timing of S2: (c1, 0.370000ns)
signal R2_h :  std_logic_vector(3 downto 0);
   -- timing of R2_h: (c1, 0.920000ns)
signal R2 :  std_logic_vector(12 downto 0);
   -- timing of R2: (c1, 0.920000ns)
signal R2s :  std_logic_vector(13 downto 0);
   -- timing of R2s: (c1, 0.920000ns)
signal R2s_h, R2s_h_d1 :  std_logic_vector(5 downto 0);
   -- timing of R2s_h: (c1, 0.920000ns)
signal R2s_l, R2s_l_d1 :  std_logic_vector(7 downto 0);
   -- timing of R2s_l: (c1, 0.920000ns)
signal T3, T3_d1 :  std_logic_vector(5 downto 0);
   -- timing of T3: (c1, 1.970000ns)
signal d3, d3_d1 :  std_logic;
   -- timing of d3: (c1, 1.970000ns)
signal S3, S3_d1 :  std_logic_vector(3 downto 0);
   -- timing of S3: (c1, 1.970000ns)
signal R3_h :  std_logic_vector(4 downto 0);
   -- timing of R3_h: (c2, 0.220000ns)
signal R3 :  std_logic_vector(12 downto 0);
   -- timing of R3: (c2, 0.220000ns)
signal R3s :  std_logic_vector(13 downto 0);
   -- timing of R3s: (c2, 0.220000ns)
signal R3s_h :  std_logic_vector(6 downto 0);
   -- timing of R3s_h: (c2, 0.220000ns)
signal R3s_l :  std_logic_vector(6 downto 0);
   -- timing of R3s_l: (c2, 0.220000ns)
signal T4 :  std_logic_vector(6 downto 0);
   -- timing of T4: (c2, 1.280000ns)
signal d4 :  std_logic;
   -- timing of d4: (c2, 1.280000ns)
signal S4, S4_d1 :  std_logic_vector(4 downto 0);
   -- timing of S4: (c2, 1.280000ns)
signal R4_h :  std_logic_vector(5 downto 0);
   -- timing of R4_h: (c2, 1.830000ns)
signal R4 :  std_logic_vector(12 downto 0);
   -- timing of R4: (c2, 1.830000ns)
signal R4s :  std_logic_vector(13 downto 0);
   -- timing of R4s: (c2, 1.830000ns)
signal R4s_h, R4s_h_d1 :  std_logic_vector(7 downto 0);
   -- timing of R4s_h: (c2, 1.830000ns)
signal R4s_l, R4s_l_d1 :  std_logic_vector(5 downto 0);
   -- timing of R4s_l: (c2, 1.830000ns)
signal T5 :  std_logic_vector(7 downto 0);
   -- timing of T5: (c3, 0.600000ns)
signal d5 :  std_logic;
   -- timing of d5: (c3, 0.600000ns)
signal S5 :  std_logic_vector(5 downto 0);
   -- timing of S5: (c3, 0.600000ns)
signal R5_h :  std_logic_vector(6 downto 0);
   -- timing of R5_h: (c3, 1.150000ns)
signal R5 :  std_logic_vector(12 downto 0);
   -- timing of R5: (c3, 1.150000ns)
signal R5s :  std_logic_vector(13 downto 0);
   -- timing of R5s: (c3, 1.150000ns)
signal R5s_h, R5s_h_d1 :  std_logic_vector(8 downto 0);
   -- timing of R5s_h: (c3, 1.150000ns)
signal R5s_l, R5s_l_d1 :  std_logic_vector(4 downto 0);
   -- timing of R5s_l: (c3, 1.150000ns)
signal T6, T6_d1 :  std_logic_vector(8 downto 0);
   -- timing of T6: (c3, 2.230000ns)
signal d6, d6_d1 :  std_logic;
   -- timing of d6: (c3, 2.230000ns)
signal S6, S6_d1 :  std_logic_vector(6 downto 0);
   -- timing of S6: (c3, 2.230000ns)
signal R6_h :  std_logic_vector(7 downto 0);
   -- timing of R6_h: (c4, 0.480000ns)
signal R6 :  std_logic_vector(12 downto 0);
   -- timing of R6: (c4, 0.480000ns)
signal R6s :  std_logic_vector(13 downto 0);
   -- timing of R6s: (c4, 0.480000ns)
signal R6s_h :  std_logic_vector(9 downto 0);
   -- timing of R6s_h: (c4, 0.480000ns)
signal R6s_l :  std_logic_vector(3 downto 0);
   -- timing of R6s_l: (c4, 0.480000ns)
signal T7 :  std_logic_vector(9 downto 0);
   -- timing of T7: (c4, 1.570000ns)
signal d7 :  std_logic;
   -- timing of d7: (c4, 1.570000ns)
signal S7, S7_d1 :  std_logic_vector(7 downto 0);
   -- timing of S7: (c4, 1.570000ns)
signal R7_h :  std_logic_vector(8 downto 0);
   -- timing of R7_h: (c4, 2.120000ns)
signal R7 :  std_logic_vector(12 downto 0);
   -- timing of R7: (c4, 2.120000ns)
signal R7s :  std_logic_vector(13 downto 0);
   -- timing of R7s: (c4, 2.120000ns)
signal R7s_h, R7s_h_d1 :  std_logic_vector(10 downto 0);
   -- timing of R7s_h: (c4, 2.120000ns)
signal R7s_l, R7s_l_d1 :  std_logic_vector(2 downto 0);
   -- timing of R7s_l: (c4, 2.120000ns)
signal T8 :  std_logic_vector(10 downto 0);
   -- timing of T8: (c5, 0.920000ns)
signal d8 :  std_logic;
   -- timing of d8: (c5, 0.920000ns)
signal S8, S8_d1 :  std_logic_vector(8 downto 0);
   -- timing of S8: (c5, 0.920000ns)
signal R8_h :  std_logic_vector(9 downto 0);
   -- timing of R8_h: (c5, 1.470000ns)
signal R8 :  std_logic_vector(12 downto 0);
   -- timing of R8: (c5, 1.470000ns)
signal R8s :  std_logic_vector(13 downto 0);
   -- timing of R8s: (c5, 1.470000ns)
signal R8s_h, R8s_h_d1 :  std_logic_vector(11 downto 0);
   -- timing of R8s_h: (c5, 1.470000ns)
signal R8s_l, R8s_l_d1 :  std_logic_vector(1 downto 0);
   -- timing of R8s_l: (c5, 1.470000ns)
signal T9 :  std_logic_vector(11 downto 0);
   -- timing of T9: (c6, 0.280000ns)
signal d9 :  std_logic;
   -- timing of d9: (c6, 0.280000ns)
signal S9 :  std_logic_vector(9 downto 0);
   -- timing of S9: (c6, 0.280000ns)
signal R9_h :  std_logic_vector(10 downto 0);
   -- timing of R9_h: (c6, 0.830000ns)
signal R9 :  std_logic_vector(12 downto 0);
   -- timing of R9: (c6, 0.830000ns)
signal R9s :  std_logic_vector(13 downto 0);
   -- timing of R9s: (c6, 0.830000ns)
signal R9s_h, R9s_h_d1 :  std_logic_vector(12 downto 0);
   -- timing of R9s_h: (c6, 0.830000ns)
signal R9s_l, R9s_l_d1 :  std_logic_vector(0 downto 0);
   -- timing of R9s_l: (c6, 0.830000ns)
signal T10, T10_d1 :  std_logic_vector(12 downto 0);
   -- timing of T10: (c6, 1.950000ns)
signal d10, d10_d1 :  std_logic;
   -- timing of d10: (c6, 1.950000ns)
signal S10, S10_d1 :  std_logic_vector(10 downto 0);
   -- timing of S10: (c6, 1.950000ns)
signal R10_h :  std_logic_vector(11 downto 0);
   -- timing of R10_h: (c7, 0.200000ns)
signal R10 :  std_logic_vector(12 downto 0);
   -- timing of R10: (c7, 0.200000ns)
signal R10s :  std_logic_vector(13 downto 0);
   -- timing of R10s: (c7, 0.200000ns)
signal R10s_h :  std_logic_vector(13 downto 0);
   -- timing of R10s_h: (c7, 0.200000ns)
signal T11 :  std_logic_vector(13 downto 0);
   -- timing of T11: (c7, 1.330000ns)
signal d11 :  std_logic;
   -- timing of d11: (c7, 1.330000ns)
signal S11 :  std_logic_vector(11 downto 0);
   -- timing of S11: (c7, 1.330000ns)
signal R11_h :  std_logic_vector(12 downto 0);
   -- timing of R11_h: (c7, 1.880000ns)
signal R11 :  std_logic_vector(12 downto 0);
   -- timing of R11: (c7, 1.880000ns)
signal fR, fR_d1 :  std_logic_vector(9 downto 0);
   -- timing of fR: (c7, 1.380000ns)
signal round, round_d1 :  std_logic;
   -- timing of round: (c7, 1.330000ns)
signal fRrnd :  std_logic_vector(9 downto 0);
   -- timing of fRrnd: (c8, 0.170000ns)
signal Rn2 :  std_logic_vector(14 downto 0);
   -- timing of Rn2: (c8, 0.170000ns)
signal xsR, xsR_d1, xsR_d2, xsR_d3, xsR_d4, xsR_d5, xsR_d6, xsR_d7, xsR_d8 :  std_logic_vector(2 downto 0);
   -- timing of xsR: (c0, 0.050000ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            eRn1_d1 <=  eRn1;
            eRn1_d2 <=  eRn1_d1;
            eRn1_d3 <=  eRn1_d2;
            eRn1_d4 <=  eRn1_d3;
            eRn1_d5 <=  eRn1_d4;
            eRn1_d6 <=  eRn1_d5;
            eRn1_d7 <=  eRn1_d6;
            eRn1_d8 <=  eRn1_d7;
            S1_d1 <=  S1;
            R1s_h_d1 <=  R1s_h;
            R1s_l_d1 <=  R1s_l;
            R2s_h_d1 <=  R2s_h;
            R2s_l_d1 <=  R2s_l;
            T3_d1 <=  T3;
            d3_d1 <=  d3;
            S3_d1 <=  S3;
            S4_d1 <=  S4;
            R4s_h_d1 <=  R4s_h;
            R4s_l_d1 <=  R4s_l;
            R5s_h_d1 <=  R5s_h;
            R5s_l_d1 <=  R5s_l;
            T6_d1 <=  T6;
            d6_d1 <=  d6;
            S6_d1 <=  S6;
            S7_d1 <=  S7;
            R7s_h_d1 <=  R7s_h;
            R7s_l_d1 <=  R7s_l;
            S8_d1 <=  S8;
            R8s_h_d1 <=  R8s_h;
            R8s_l_d1 <=  R8s_l;
            R9s_h_d1 <=  R9s_h;
            R9s_l_d1 <=  R9s_l;
            T10_d1 <=  T10;
            d10_d1 <=  d10;
            S10_d1 <=  S10;
            fR_d1 <=  fR;
            round_d1 <=  round;
            xsR_d1 <=  xsR;
            xsR_d2 <=  xsR_d1;
            xsR_d3 <=  xsR_d2;
            xsR_d4 <=  xsR_d3;
            xsR_d5 <=  xsR_d4;
            xsR_d6 <=  xsR_d5;
            xsR_d7 <=  xsR_d6;
            xsR_d8 <=  xsR_d7;
         end if;
      end process;
   fracX <= X(9 downto 0); -- fraction
   eRn0 <= "0" & X(14 downto 11); -- exponent
   xsX <= X(17 downto 15); -- exception and sign
   eRn1 <= eRn0 + ("00" & (2 downto 0 => '1')) + X(10);
   -- now implementing the recurrence: d_i has position -i 
   --  this is a binary restoring algorithm, see e.g. Parhami book 2nd ed. p. 438
   --  recurrence is R_i = 2R_{i-1} -2d_iS_{i-1} - 2^{-i}di^2  for i in {1..n}
   --  so try  T_i = 2R_{i-1} -2S_{i-1} - 2^{-i} 
   --  If T_i>=0 then d_{i}=1 and R_i=T_i 
   --  If T_i<0 then d_{i}=0 and R_i=2R_{i-1} 
   --  this is a binary restoring algorithm, see e.g. Parhami book 2nd ed. p. 438
    -- initialization 
   d0 <= '1';
   S0 <= "1";
   R0 <= "00" & fracX & "0" when X(10) = '1' else   -- parity of EX-E0 is opposite to that of EX
          fracX(9) & (not fracX(9)) & fracX(8 downto 0) & "00"; -- pre-normalization
   -- Step 1
   R0s <= R0 & "0";
   R0s_h <= R0s(13 downto 10);
   R0s_l <= R0s(9 downto 0);
   T1 <= R0s_h - ("0" & S0 & "01"); -- tentative subtraction 
   d1 <= not T1(3); -- next digit
   S1 <= S0 & d1; 
   R1_h <= T1(2 downto 0)   when d1= '1' else
          R0s_h(2 downto 0); 
   R1 <= R1_h & R0s_l; 
   -- Step 2
   R1s <= R1 & "0";
   R1s_h <= R1s(13 downto 9);
   R1s_l <= R1s(8 downto 0);
   T2 <= R1s_h_d1 - ("0" & S1_d1 & "01"); -- tentative subtraction 
   d2 <= not T2(4); -- next digit
   S2 <= S1_d1 & d2; 
   R2_h <= T2(3 downto 0)   when d2= '1' else
          R1s_h_d1(3 downto 0); 
   R2 <= R2_h & R1s_l_d1; 
   -- Step 3
   R2s <= R2 & "0";
   R2s_h <= R2s(13 downto 8);
   R2s_l <= R2s(7 downto 0);
   T3 <= R2s_h - ("0" & S2 & "01"); -- tentative subtraction 
   d3 <= not T3(5); -- next digit
   S3 <= S2 & d3; 
   R3_h <= T3_d1(4 downto 0)   when d3_d1= '1' else
          R2s_h_d1(4 downto 0); 
   R3 <= R3_h & R2s_l_d1; 
   -- Step 4
   R3s <= R3 & "0";
   R3s_h <= R3s(13 downto 7);
   R3s_l <= R3s(6 downto 0);
   T4 <= R3s_h - ("0" & S3_d1 & "01"); -- tentative subtraction 
   d4 <= not T4(6); -- next digit
   S4 <= S3_d1 & d4; 
   R4_h <= T4(5 downto 0)   when d4= '1' else
          R3s_h(5 downto 0); 
   R4 <= R4_h & R3s_l; 
   -- Step 5
   R4s <= R4 & "0";
   R4s_h <= R4s(13 downto 6);
   R4s_l <= R4s(5 downto 0);
   T5 <= R4s_h_d1 - ("0" & S4_d1 & "01"); -- tentative subtraction 
   d5 <= not T5(7); -- next digit
   S5 <= S4_d1 & d5; 
   R5_h <= T5(6 downto 0)   when d5= '1' else
          R4s_h_d1(6 downto 0); 
   R5 <= R5_h & R4s_l_d1; 
   -- Step 6
   R5s <= R5 & "0";
   R5s_h <= R5s(13 downto 5);
   R5s_l <= R5s(4 downto 0);
   T6 <= R5s_h - ("0" & S5 & "01"); -- tentative subtraction 
   d6 <= not T6(8); -- next digit
   S6 <= S5 & d6; 
   R6_h <= T6_d1(7 downto 0)   when d6_d1= '1' else
          R5s_h_d1(7 downto 0); 
   R6 <= R6_h & R5s_l_d1; 
   -- Step 7
   R6s <= R6 & "0";
   R6s_h <= R6s(13 downto 4);
   R6s_l <= R6s(3 downto 0);
   T7 <= R6s_h - ("0" & S6_d1 & "01"); -- tentative subtraction 
   d7 <= not T7(9); -- next digit
   S7 <= S6_d1 & d7; 
   R7_h <= T7(8 downto 0)   when d7= '1' else
          R6s_h(8 downto 0); 
   R7 <= R7_h & R6s_l; 
   -- Step 8
   R7s <= R7 & "0";
   R7s_h <= R7s(13 downto 3);
   R7s_l <= R7s(2 downto 0);
   T8 <= R7s_h_d1 - ("0" & S7_d1 & "01"); -- tentative subtraction 
   d8 <= not T8(10); -- next digit
   S8 <= S7_d1 & d8; 
   R8_h <= T8(9 downto 0)   when d8= '1' else
          R7s_h_d1(9 downto 0); 
   R8 <= R8_h & R7s_l_d1; 
   -- Step 9
   R8s <= R8 & "0";
   R8s_h <= R8s(13 downto 2);
   R8s_l <= R8s(1 downto 0);
   T9 <= R8s_h_d1 - ("0" & S8_d1 & "01"); -- tentative subtraction 
   d9 <= not T9(11); -- next digit
   S9 <= S8_d1 & d9; 
   R9_h <= T9(10 downto 0)   when d9= '1' else
          R8s_h_d1(10 downto 0); 
   R9 <= R9_h & R8s_l_d1; 
   -- Step 10
   R9s <= R9 & "0";
   R9s_h <= R9s(13 downto 1);
   R9s_l <= R9s(0 downto 0);
   T10 <= R9s_h - ("0" & S9 & "01"); -- tentative subtraction 
   d10 <= not T10(12); -- next digit
   S10 <= S9 & d10; 
   R10_h <= T10_d1(11 downto 0)   when d10_d1= '1' else
          R9s_h_d1(11 downto 0); 
   R10 <= R10_h & R9s_l_d1; 
   -- Step 11
   R10s <= R10 & "0";
   R10s_h <= R10s(13 downto 0);
   T11 <= R10s_h - ("0" & S10_d1 & "01"); -- tentative subtraction 
   d11 <= not T11(13); -- next digit
   S11 <= S10_d1 & d11; 
   R11_h <= T11(12 downto 0)   when d11= '1' else
          R10s_h(12 downto 0); 
   R11 <= R11_h; 
   fR <= S11(10 downto 1);-- removing leading 1
   round <= d11; -- round bit
   fRrnd <= fR_d1 + ((9 downto 1 => '0') & round_d1); -- rounding sqrt never changes exponents 
   Rn2 <= eRn1_d8 & fRrnd;
   -- sign and exception processing
   with xsX  select 
      xsR <= "010"  when "010",  -- normal case
             "100"  when "100",  -- +infty
             "000"  when "000",  -- +0
             "001"  when "001",  -- the infamous sqrt(-0)=-0
             "110"  when others; -- return NaN
   R <= xsR_d8 & Rn2; 
end architecture;
