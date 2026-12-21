--------------------------------------------------------------------------------
--                          selFunction_Freq400_uid4
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Florent de Dinechin, Bogdan Pasca (2007-2022)
--------------------------------------------------------------------------------
-- combinatorial
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X
-- Output signals: Y
--  approx. input signal timings: X: (c0, 0.000000ns)
--  approx. output signal timings: Y: (c0, 0.550000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity selFunction_Freq400_uid4 is
    port (X : in  std_logic_vector(4 downto 0);
          Y : out  std_logic_vector(2 downto 0)   );
end entity;

architecture arch of selFunction_Freq400_uid4 is
signal Y0 :  std_logic_vector(2 downto 0);
   -- timing of Y0: (c0, 0.550000ns)
signal Y1 :  std_logic_vector(2 downto 0);
   -- timing of Y1: (c0, 0.550000ns)
begin
   with X  select  Y0 <= 
      "000" when "00000",
      "000" when "00001",
      "001" when "00010",
      "001" when "00011",
      "010" when "00100",
      "001" when "00101",
      "011" when "00110",
      "010" when "00111",
      "011" when "01000",
      "011" when "01001",
      "011" when "01010",
      "011" when "01011",
      "011" when "01100",
      "011" when "01101",
      "011" when "01110",
      "011" when "01111",
      "101" when "10000",
      "101" when "10001",
      "101" when "10010",
      "101" when "10011",
      "101" when "10100",
      "101" when "10101",
      "101" when "10110",
      "101" when "10111",
      "101" when "11000",
      "110" when "11001",
      "110" when "11010",
      "110" when "11011",
      "111" when "11100",
      "111" when "11101",
      "111" when "11110",
      "111" when "11111",
      "---" when others;
   Y1 <= Y0; -- for the possible blockram register
   Y <= Y1;
end architecture;

--------------------------------------------------------------------------------
--                            fdiv16_flo_internal
--                         (FPDiv_5_10_Freq400_uid2)
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Maxime Christ, Florent de Dinechin (2015)
--------------------------------------------------------------------------------
-- Pipeline depth: 10 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X Y
-- Output signals: R
--  approx. input signal timings: X: (c0, 0.000000ns)Y: (c0, 0.000000ns)
--  approx. output signal timings: R: (c10, 1.097692ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity fdiv16_flo_internal is
    port (clk : in std_logic;
          X : in  std_logic_vector(5+10+2 downto 0);
          Y : in  std_logic_vector(5+10+2 downto 0);
          R : out  std_logic_vector(5+10+2 downto 0)   );
end entity;

architecture arch of fdiv16_flo_internal is
   component selFunction_Freq400_uid4 is
      port ( X : in  std_logic_vector(4 downto 0);
             Y : out  std_logic_vector(2 downto 0)   );
   end component;

signal fX :  std_logic_vector(10 downto 0);
   -- timing of fX: (c0, 0.000000ns)
signal fY :  std_logic_vector(10 downto 0);
   -- timing of fY: (c0, 0.000000ns)
signal expR0, expR0_d1, expR0_d2, expR0_d3, expR0_d4, expR0_d5, expR0_d6, expR0_d7, expR0_d8, expR0_d9, expR0_d10 :  std_logic_vector(6 downto 0);
   -- timing of expR0: (c0, 0.000000ns)
signal sR, sR_d1, sR_d2, sR_d3, sR_d4, sR_d5, sR_d6, sR_d7, sR_d8, sR_d9, sR_d10 :  std_logic;
   -- timing of sR: (c0, 0.050000ns)
signal exnXY :  std_logic_vector(3 downto 0);
   -- timing of exnXY: (c0, 0.000000ns)
signal exnR0, exnR0_d1, exnR0_d2, exnR0_d3, exnR0_d4, exnR0_d5, exnR0_d6, exnR0_d7, exnR0_d8, exnR0_d9, exnR0_d10 :  std_logic_vector(1 downto 0);
   -- timing of exnR0: (c0, 0.050000ns)
signal D, D_d1, D_d2, D_d3, D_d4, D_d5, D_d6, D_d7, D_d8 :  std_logic_vector(10 downto 0);
   -- timing of D: (c0, 0.000000ns)
signal psX :  std_logic_vector(11 downto 0);
   -- timing of psX: (c0, 0.000000ns)
signal Dx3, Dx3_d1, Dx3_d2, Dx3_d3, Dx3_d4, Dx3_d5, Dx3_d6, Dx3_d7, Dx3_d8 :  std_logic_vector(11 downto 0);
   -- timing of Dx3: (c0, 1.110000ns)
signal betaw7, betaw7_d1 :  std_logic_vector(13 downto 0);
   -- timing of betaw7: (c0, 0.000000ns)
signal sel7 :  std_logic_vector(4 downto 0);
   -- timing of sel7: (c0, 0.000000ns)
signal q7, q7_d1 :  std_logic_vector(2 downto 0);
   -- timing of q7: (c0, 0.550000ns)
signal q7_copy5 :  std_logic_vector(2 downto 0);
   -- timing of q7_copy5: (c0, 0.000000ns)
signal absq7D :  std_logic_vector(13 downto 0);
   -- timing of absq7D: (c1, 0.155385ns)
signal w6 :  std_logic_vector(13 downto 0);
   -- timing of w6: (c1, 1.285385ns)
signal betaw6, betaw6_d1 :  std_logic_vector(13 downto 0);
   -- timing of betaw6: (c1, 1.285385ns)
signal sel6 :  std_logic_vector(4 downto 0);
   -- timing of sel6: (c1, 1.285385ns)
signal q6, q6_d1 :  std_logic_vector(2 downto 0);
   -- timing of q6: (c1, 1.835385ns)
signal q6_copy6 :  std_logic_vector(2 downto 0);
   -- timing of q6_copy6: (c1, 1.285385ns)
signal absq6D :  std_logic_vector(13 downto 0);
   -- timing of absq6D: (c2, 0.880769ns)
signal w5 :  std_logic_vector(13 downto 0);
   -- timing of w5: (c2, 2.010769ns)
signal betaw5, betaw5_d1, betaw5_d2 :  std_logic_vector(13 downto 0);
   -- timing of betaw5: (c2, 2.010769ns)
signal sel5 :  std_logic_vector(4 downto 0);
   -- timing of sel5: (c2, 2.010769ns)
signal q5, q5_d1 :  std_logic_vector(2 downto 0);
   -- timing of q5: (c3, 0.260769ns)
signal q5_copy7, q5_copy7_d1 :  std_logic_vector(2 downto 0);
   -- timing of q5_copy7: (c2, 2.010769ns)
signal absq5D, absq5D_d1 :  std_logic_vector(13 downto 0);
   -- timing of absq5D: (c3, 1.606154ns)
signal w4 :  std_logic_vector(13 downto 0);
   -- timing of w4: (c4, 0.436154ns)
signal betaw4, betaw4_d1 :  std_logic_vector(13 downto 0);
   -- timing of betaw4: (c4, 0.436154ns)
signal sel4 :  std_logic_vector(4 downto 0);
   -- timing of sel4: (c4, 0.436154ns)
signal q4, q4_d1 :  std_logic_vector(2 downto 0);
   -- timing of q4: (c4, 0.986154ns)
signal q4_copy8 :  std_logic_vector(2 downto 0);
   -- timing of q4_copy8: (c4, 0.436154ns)
signal absq4D :  std_logic_vector(13 downto 0);
   -- timing of absq4D: (c5, 0.031538ns)
signal w3 :  std_logic_vector(13 downto 0);
   -- timing of w3: (c5, 1.161538ns)
signal betaw3, betaw3_d1 :  std_logic_vector(13 downto 0);
   -- timing of betaw3: (c5, 1.161538ns)
signal sel3 :  std_logic_vector(4 downto 0);
   -- timing of sel3: (c5, 1.161538ns)
signal q3, q3_d1 :  std_logic_vector(2 downto 0);
   -- timing of q3: (c5, 1.711538ns)
signal q3_copy9 :  std_logic_vector(2 downto 0);
   -- timing of q3_copy9: (c5, 1.161538ns)
signal absq3D :  std_logic_vector(13 downto 0);
   -- timing of absq3D: (c6, 0.756923ns)
signal w2 :  std_logic_vector(13 downto 0);
   -- timing of w2: (c6, 1.886923ns)
signal betaw2, betaw2_d1, betaw2_d2 :  std_logic_vector(13 downto 0);
   -- timing of betaw2: (c6, 1.886923ns)
signal sel2 :  std_logic_vector(4 downto 0);
   -- timing of sel2: (c6, 1.886923ns)
signal q2, q2_d1 :  std_logic_vector(2 downto 0);
   -- timing of q2: (c7, 0.136923ns)
signal q2_copy10, q2_copy10_d1 :  std_logic_vector(2 downto 0);
   -- timing of q2_copy10: (c6, 1.886923ns)
signal absq2D, absq2D_d1 :  std_logic_vector(13 downto 0);
   -- timing of absq2D: (c7, 1.482308ns)
signal w1 :  std_logic_vector(13 downto 0);
   -- timing of w1: (c8, 0.312308ns)
signal betaw1, betaw1_d1 :  std_logic_vector(13 downto 0);
   -- timing of betaw1: (c8, 0.312308ns)
signal sel1 :  std_logic_vector(4 downto 0);
   -- timing of sel1: (c8, 0.312308ns)
signal q1, q1_d1 :  std_logic_vector(2 downto 0);
   -- timing of q1: (c8, 0.862308ns)
signal q1_copy11 :  std_logic_vector(2 downto 0);
   -- timing of q1_copy11: (c8, 0.312308ns)
signal absq1D, absq1D_d1 :  std_logic_vector(13 downto 0);
   -- timing of absq1D: (c8, 2.207692ns)
signal w0 :  std_logic_vector(13 downto 0);
   -- timing of w0: (c9, 1.037692ns)
signal wfinal :  std_logic_vector(11 downto 0);
   -- timing of wfinal: (c9, 1.037692ns)
signal qM0 :  std_logic;
   -- timing of qM0: (c9, 1.037692ns)
signal qP7, qP7_d1, qP7_d2, qP7_d3, qP7_d4, qP7_d5, qP7_d6, qP7_d7, qP7_d8 :  std_logic_vector(1 downto 0);
   -- timing of qP7: (c0, 0.550000ns)
signal qM7, qM7_d1, qM7_d2, qM7_d3, qM7_d4, qM7_d5, qM7_d6, qM7_d7, qM7_d8, qM7_d9 :  std_logic_vector(1 downto 0);
   -- timing of qM7: (c0, 0.550000ns)
signal qP6, qP6_d1, qP6_d2, qP6_d3, qP6_d4, qP6_d5, qP6_d6, qP6_d7 :  std_logic_vector(1 downto 0);
   -- timing of qP6: (c1, 1.835385ns)
signal qM6, qM6_d1, qM6_d2, qM6_d3, qM6_d4, qM6_d5, qM6_d6, qM6_d7, qM6_d8 :  std_logic_vector(1 downto 0);
   -- timing of qM6: (c1, 1.835385ns)
signal qP5, qP5_d1, qP5_d2, qP5_d3, qP5_d4, qP5_d5 :  std_logic_vector(1 downto 0);
   -- timing of qP5: (c3, 0.260769ns)
signal qM5, qM5_d1, qM5_d2, qM5_d3, qM5_d4, qM5_d5, qM5_d6 :  std_logic_vector(1 downto 0);
   -- timing of qM5: (c3, 0.260769ns)
signal qP4, qP4_d1, qP4_d2, qP4_d3, qP4_d4 :  std_logic_vector(1 downto 0);
   -- timing of qP4: (c4, 0.986154ns)
signal qM4, qM4_d1, qM4_d2, qM4_d3, qM4_d4, qM4_d5 :  std_logic_vector(1 downto 0);
   -- timing of qM4: (c4, 0.986154ns)
signal qP3, qP3_d1, qP3_d2, qP3_d3 :  std_logic_vector(1 downto 0);
   -- timing of qP3: (c5, 1.711538ns)
signal qM3, qM3_d1, qM3_d2, qM3_d3, qM3_d4 :  std_logic_vector(1 downto 0);
   -- timing of qM3: (c5, 1.711538ns)
signal qP2, qP2_d1 :  std_logic_vector(1 downto 0);
   -- timing of qP2: (c7, 0.136923ns)
signal qM2, qM2_d1, qM2_d2 :  std_logic_vector(1 downto 0);
   -- timing of qM2: (c7, 0.136923ns)
signal qP1 :  std_logic_vector(1 downto 0);
   -- timing of qP1: (c8, 0.862308ns)
signal qM1, qM1_d1 :  std_logic_vector(1 downto 0);
   -- timing of qM1: (c8, 0.862308ns)
signal qP, qP_d1 :  std_logic_vector(13 downto 0);
   -- timing of qP: (c8, 0.862308ns)
signal qM :  std_logic_vector(13 downto 0);
   -- timing of qM: (c9, 1.037692ns)
signal quotient :  std_logic_vector(13 downto 0);
   -- timing of quotient: (c9, 2.187692ns)
signal mR, mR_d1 :  std_logic_vector(12 downto 0);
   -- timing of mR: (c9, 2.237692ns)
signal fRnorm, fRnorm_d1 :  std_logic_vector(10 downto 0);
   -- timing of fRnorm: (c9, 2.287692ns)
signal round :  std_logic;
   -- timing of round: (c10, 0.037692ns)
signal expR1 :  std_logic_vector(6 downto 0);
   -- timing of expR1: (c10, 0.997692ns)
signal expfrac :  std_logic_vector(16 downto 0);
   -- timing of expfrac: (c10, 0.997692ns)
signal expfracR :  std_logic_vector(16 downto 0);
   -- timing of expfracR: (c10, 0.997692ns)
signal exnR :  std_logic_vector(1 downto 0);
   -- timing of exnR: (c10, 1.047692ns)
signal exnRfinal :  std_logic_vector(1 downto 0);
   -- timing of exnRfinal: (c10, 1.097692ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            expR0_d1 <=  expR0;
            expR0_d2 <=  expR0_d1;
            expR0_d3 <=  expR0_d2;
            expR0_d4 <=  expR0_d3;
            expR0_d5 <=  expR0_d4;
            expR0_d6 <=  expR0_d5;
            expR0_d7 <=  expR0_d6;
            expR0_d8 <=  expR0_d7;
            expR0_d9 <=  expR0_d8;
            expR0_d10 <=  expR0_d9;
            sR_d1 <=  sR;
            sR_d2 <=  sR_d1;
            sR_d3 <=  sR_d2;
            sR_d4 <=  sR_d3;
            sR_d5 <=  sR_d4;
            sR_d6 <=  sR_d5;
            sR_d7 <=  sR_d6;
            sR_d8 <=  sR_d7;
            sR_d9 <=  sR_d8;
            sR_d10 <=  sR_d9;
            exnR0_d1 <=  exnR0;
            exnR0_d2 <=  exnR0_d1;
            exnR0_d3 <=  exnR0_d2;
            exnR0_d4 <=  exnR0_d3;
            exnR0_d5 <=  exnR0_d4;
            exnR0_d6 <=  exnR0_d5;
            exnR0_d7 <=  exnR0_d6;
            exnR0_d8 <=  exnR0_d7;
            exnR0_d9 <=  exnR0_d8;
            exnR0_d10 <=  exnR0_d9;
            D_d1 <=  D;
            D_d2 <=  D_d1;
            D_d3 <=  D_d2;
            D_d4 <=  D_d3;
            D_d5 <=  D_d4;
            D_d6 <=  D_d5;
            D_d7 <=  D_d6;
            D_d8 <=  D_d7;
            Dx3_d1 <=  Dx3;
            Dx3_d2 <=  Dx3_d1;
            Dx3_d3 <=  Dx3_d2;
            Dx3_d4 <=  Dx3_d3;
            Dx3_d5 <=  Dx3_d4;
            Dx3_d6 <=  Dx3_d5;
            Dx3_d7 <=  Dx3_d6;
            Dx3_d8 <=  Dx3_d7;
            betaw7_d1 <=  betaw7;
            q7_d1 <=  q7;
            betaw6_d1 <=  betaw6;
            q6_d1 <=  q6;
            betaw5_d1 <=  betaw5;
            betaw5_d2 <=  betaw5_d1;
            q5_d1 <=  q5;
            q5_copy7_d1 <=  q5_copy7;
            absq5D_d1 <=  absq5D;
            betaw4_d1 <=  betaw4;
            q4_d1 <=  q4;
            betaw3_d1 <=  betaw3;
            q3_d1 <=  q3;
            betaw2_d1 <=  betaw2;
            betaw2_d2 <=  betaw2_d1;
            q2_d1 <=  q2;
            q2_copy10_d1 <=  q2_copy10;
            absq2D_d1 <=  absq2D;
            betaw1_d1 <=  betaw1;
            q1_d1 <=  q1;
            absq1D_d1 <=  absq1D;
            qP7_d1 <=  qP7;
            qP7_d2 <=  qP7_d1;
            qP7_d3 <=  qP7_d2;
            qP7_d4 <=  qP7_d3;
            qP7_d5 <=  qP7_d4;
            qP7_d6 <=  qP7_d5;
            qP7_d7 <=  qP7_d6;
            qP7_d8 <=  qP7_d7;
            qM7_d1 <=  qM7;
            qM7_d2 <=  qM7_d1;
            qM7_d3 <=  qM7_d2;
            qM7_d4 <=  qM7_d3;
            qM7_d5 <=  qM7_d4;
            qM7_d6 <=  qM7_d5;
            qM7_d7 <=  qM7_d6;
            qM7_d8 <=  qM7_d7;
            qM7_d9 <=  qM7_d8;
            qP6_d1 <=  qP6;
            qP6_d2 <=  qP6_d1;
            qP6_d3 <=  qP6_d2;
            qP6_d4 <=  qP6_d3;
            qP6_d5 <=  qP6_d4;
            qP6_d6 <=  qP6_d5;
            qP6_d7 <=  qP6_d6;
            qM6_d1 <=  qM6;
            qM6_d2 <=  qM6_d1;
            qM6_d3 <=  qM6_d2;
            qM6_d4 <=  qM6_d3;
            qM6_d5 <=  qM6_d4;
            qM6_d6 <=  qM6_d5;
            qM6_d7 <=  qM6_d6;
            qM6_d8 <=  qM6_d7;
            qP5_d1 <=  qP5;
            qP5_d2 <=  qP5_d1;
            qP5_d3 <=  qP5_d2;
            qP5_d4 <=  qP5_d3;
            qP5_d5 <=  qP5_d4;
            qM5_d1 <=  qM5;
            qM5_d2 <=  qM5_d1;
            qM5_d3 <=  qM5_d2;
            qM5_d4 <=  qM5_d3;
            qM5_d5 <=  qM5_d4;
            qM5_d6 <=  qM5_d5;
            qP4_d1 <=  qP4;
            qP4_d2 <=  qP4_d1;
            qP4_d3 <=  qP4_d2;
            qP4_d4 <=  qP4_d3;
            qM4_d1 <=  qM4;
            qM4_d2 <=  qM4_d1;
            qM4_d3 <=  qM4_d2;
            qM4_d4 <=  qM4_d3;
            qM4_d5 <=  qM4_d4;
            qP3_d1 <=  qP3;
            qP3_d2 <=  qP3_d1;
            qP3_d3 <=  qP3_d2;
            qM3_d1 <=  qM3;
            qM3_d2 <=  qM3_d1;
            qM3_d3 <=  qM3_d2;
            qM3_d4 <=  qM3_d3;
            qP2_d1 <=  qP2;
            qM2_d1 <=  qM2;
            qM2_d2 <=  qM2_d1;
            qM1_d1 <=  qM1;
            qP_d1 <=  qP;
            mR_d1 <=  mR;
            fRnorm_d1 <=  fRnorm;
         end if;
      end process;
   fX <= "1" & X(9 downto 0);
   fY <= "1" & Y(9 downto 0);
   -- exponent difference, sign and exception combination computed early, to have fewer bits to pipeline
   expR0 <= ("00" & X(14 downto 10)) - ("00" & Y(14 downto 10));
   sR <= X(15) xor Y(15);
   -- early exception handling 
   exnXY <= X(17 downto 16) & Y(17 downto 16);
   with exnXY  select 
      exnR0 <= 
         "01"	 when "0101",										-- normal
         "00"	 when "0001" | "0010" | "0110", -- zero
         "10"	 when "0100" | "1000" | "1001", -- overflow
         "11"	 when others;										-- NaN
   D <= fY ;
   psX <= "0" & fX ;
    -- compute 3D
   Dx3 <= ("0" & D) + (D & "0");
   betaw7 <=  "0" & psX & "0";
   sel7 <= betaw7(13 downto 10) & D(9 downto 9);
   SelFunctionTable7: selFunction_Freq400_uid4
      port map ( X => sel7,
                 Y => q7_copy5);
   q7 <= q7_copy5; -- output copy to hold a pipeline register if needed

   with q7_d1  select 
      absq7D <= 
         "000" & D_d1  		   when "001" | "111",
         "00" & D_d1 & "0"	 when "010" | "110",
         "00" & Dx3_d1    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q7_d1(2)  select 
   w6<= betaw7_d1 - absq7D when '0',
         betaw7_d1 + absq7D when others;

   betaw6 <= w6(11 downto 0) & "00"; -- multiplication by the radix
   sel6 <= betaw6(13 downto 10) & D_d1(9 downto 9);
   SelFunctionTable6: selFunction_Freq400_uid4
      port map ( X => sel6,
                 Y => q6_copy6);
   q6 <= q6_copy6; -- output copy to hold a pipeline register if needed

   with q6_d1  select 
      absq6D <= 
         "000" & D_d2  		   when "001" | "111",
         "00" & D_d2 & "0"	 when "010" | "110",
         "00" & Dx3_d2    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q6_d1(2)  select 
   w5<= betaw6_d1 - absq6D when '0',
         betaw6_d1 + absq6D when others;

   betaw5 <= w5(11 downto 0) & "00"; -- multiplication by the radix
   sel5 <= betaw5(13 downto 10) & D_d2(9 downto 9);
   SelFunctionTable5: selFunction_Freq400_uid4
      port map ( X => sel5,
                 Y => q5_copy7);
   q5 <= q5_copy7_d1; -- output copy to hold a pipeline register if needed

   with q5  select 
      absq5D <= 
         "000" & D_d3  		   when "001" | "111",
         "00" & D_d3 & "0"	 when "010" | "110",
         "00" & Dx3_d3    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q5_d1(2)  select 
   w4<= betaw5_d2 - absq5D_d1 when '0',
         betaw5_d2 + absq5D_d1 when others;

   betaw4 <= w4(11 downto 0) & "00"; -- multiplication by the radix
   sel4 <= betaw4(13 downto 10) & D_d4(9 downto 9);
   SelFunctionTable4: selFunction_Freq400_uid4
      port map ( X => sel4,
                 Y => q4_copy8);
   q4 <= q4_copy8; -- output copy to hold a pipeline register if needed

   with q4_d1  select 
      absq4D <= 
         "000" & D_d5  		   when "001" | "111",
         "00" & D_d5 & "0"	 when "010" | "110",
         "00" & Dx3_d5    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q4_d1(2)  select 
   w3<= betaw4_d1 - absq4D when '0',
         betaw4_d1 + absq4D when others;

   betaw3 <= w3(11 downto 0) & "00"; -- multiplication by the radix
   sel3 <= betaw3(13 downto 10) & D_d5(9 downto 9);
   SelFunctionTable3: selFunction_Freq400_uid4
      port map ( X => sel3,
                 Y => q3_copy9);
   q3 <= q3_copy9; -- output copy to hold a pipeline register if needed

   with q3_d1  select 
      absq3D <= 
         "000" & D_d6  		   when "001" | "111",
         "00" & D_d6 & "0"	 when "010" | "110",
         "00" & Dx3_d6    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q3_d1(2)  select 
   w2<= betaw3_d1 - absq3D when '0',
         betaw3_d1 + absq3D when others;

   betaw2 <= w2(11 downto 0) & "00"; -- multiplication by the radix
   sel2 <= betaw2(13 downto 10) & D_d6(9 downto 9);
   SelFunctionTable2: selFunction_Freq400_uid4
      port map ( X => sel2,
                 Y => q2_copy10);
   q2 <= q2_copy10_d1; -- output copy to hold a pipeline register if needed

   with q2  select 
      absq2D <= 
         "000" & D_d7  		   when "001" | "111",
         "00" & D_d7 & "0"	 when "010" | "110",
         "00" & Dx3_d7    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q2_d1(2)  select 
   w1<= betaw2_d2 - absq2D_d1 when '0',
         betaw2_d2 + absq2D_d1 when others;

   betaw1 <= w1(11 downto 0) & "00"; -- multiplication by the radix
   sel1 <= betaw1(13 downto 10) & D_d8(9 downto 9);
   SelFunctionTable1: selFunction_Freq400_uid4
      port map ( X => sel1,
                 Y => q1_copy11);
   q1 <= q1_copy11; -- output copy to hold a pipeline register if needed

   with q1  select 
      absq1D <= 
         "000" & D_d8  		   when "001" | "111",
         "00" & D_d8 & "0"	 when "010" | "110",
         "00" & Dx3_d8    	   when "011" | "101",
         (13 downto 0 => '0')	when others;

   with q1_d1(2)  select 
   w0<= betaw1_d1 - absq1D_d1 when '0',
         betaw1_d1 + absq1D_d1 when others;

   wfinal <= w0(11 downto 0);
   qM0 <= wfinal(11); -- rounding bit is the sign of the remainder
   qP7 <=      q7(1 downto 0);
   qM7 <=      q7(2) & "0";
   qP6 <=      q6(1 downto 0);
   qM6 <=      q6(2) & "0";
   qP5 <=      q5(1 downto 0);
   qM5 <=      q5(2) & "0";
   qP4 <=      q4(1 downto 0);
   qM4 <=      q4(2) & "0";
   qP3 <=      q3(1 downto 0);
   qM3 <=      q3(2) & "0";
   qP2 <=      q2(1 downto 0);
   qM2 <=      q2(2) & "0";
   qP1 <=      q1(1 downto 0);
   qM1 <=      q1(2) & "0";
   qP <= qP7_d8 & qP6_d7 & qP5_d5 & qP4_d4 & qP3_d3 & qP2_d1 & qP1;
   qM <= qM7_d9(0) & qM6_d8 & qM5_d6 & qM4_d5 & qM3_d4 & qM2_d2 & qM1_d1 & qM0;
   quotient <= qP_d1 - qM;
   -- We need a mR in (0, -wf-2) format: 1+wF fraction bits, 1 round bit, and 1 guard bit for the normalisation,
   -- quotient is the truncation of the exact quotient to at least 2^(-wF-2) bits
   -- now discarding its possible known MSB zeroes, and dropping the possible extra LSB bit (due to radix 4) 
   mR <= quotient(13 downto 1); 
   -- normalisation
   fRnorm <=    mR(11 downto 1)  when mR(12)= '1'
           else mR(10 downto 0);  -- now fRnorm is a (-1, -wF-1) fraction
   round <= fRnorm_d1(0); 
   expR1 <= expR0_d10 + ("000" & (3 downto 1 => '1') & mR_d1(12)); -- add back bias
   -- final rounding
   expfrac <= expR1 & fRnorm_d1(10 downto 1) ;
   expfracR <= expfrac + ((16 downto 1 => '0') & round);
   exnR <=      "00"  when expfracR(16) = '1'   -- underflow
           else "10"  when  expfracR(16 downto 15) =  "01" -- overflow
           else "01";      -- 00, normal case
   with exnR0_d10  select 
      exnRfinal <= 
         exnR   when "01", -- normal
         exnR0_d10  when others;
   R <= exnRfinal & sR_d10 & expfracR(14 downto 0);
end architecture;

