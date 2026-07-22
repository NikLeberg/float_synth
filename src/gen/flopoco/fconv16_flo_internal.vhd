--------------------------------------------------------------------------------
--                          IntAdder_16_Freq400_uid5
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca, Florent de Dinechin (2008-2016)
--------------------------------------------------------------------------------
-- Pipeline depth: 0 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X Y Cin
-- Output signals: R
--  approx. input signal timings: X: (c0, 0.000000ns)Y: (c0, 0.000000ns)Cin: (c0, 0.000000ns)
--  approx. output signal timings: R: (c0, 1.150000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity IntAdder_16_Freq400_uid5 is
    port (clk : in std_logic;
          X : in  std_logic_vector(15 downto 0);
          Y : in  std_logic_vector(15 downto 0);
          Cin : in  std_logic;
          R : out  std_logic_vector(15 downto 0)   );
end entity;

architecture arch of IntAdder_16_Freq400_uid5 is
signal Rtmp :  std_logic_vector(15 downto 0);
   -- timing of Rtmp: (c0, 1.150000ns)
begin
   Rtmp <= X + Y + Cin;
   R <= Rtmp;
end architecture;

--------------------------------------------------------------------------------
--                   Normalizer_ZStk_16_12_16_Freq400_uid7
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Florent de Dinechin, (2007-2020)
--------------------------------------------------------------------------------
-- Pipeline depth: 2 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X
-- Output signals: Count R Sticky
--  approx. input signal timings: X: (c0, 1.150000ns)
--  approx. output signal timings: Count: (c2, 1.590000ns)R: (c2, 2.140000ns)Sticky: (c2, 2.150000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity Normalizer_ZStk_16_12_16_Freq400_uid7 is
    port (clk : in std_logic;
          X : in  std_logic_vector(15 downto 0);
          Count : out  std_logic_vector(4 downto 0);
          R : out  std_logic_vector(11 downto 0);
          Sticky : out  std_logic   );
end entity;

architecture arch of Normalizer_ZStk_16_12_16_Freq400_uid7 is
signal level5 :  std_logic_vector(15 downto 0);
   -- timing of level5: (c0, 1.150000ns)
signal sticky5 :  std_logic;
   -- timing of sticky5: (c0, 0.000000ns)
signal count4, count4_d1, count4_d2 :  std_logic;
   -- timing of count4: (c0, 1.740000ns)
signal level4, level4_d1 :  std_logic_vector(15 downto 0);
   -- timing of level4: (c0, 2.290000ns)
signal sticky_high_4 :  std_logic;
   -- timing of sticky_high_4: (c0, 0.000000ns)
signal sticky_low_4 :  std_logic;
   -- timing of sticky_low_4: (c0, 0.000000ns)
signal sticky4, sticky4_d1 :  std_logic;
   -- timing of sticky4: (c0, 2.300000ns)
signal count3, count3_d1 :  std_logic;
   -- timing of count3: (c1, 0.560000ns)
signal level3 :  std_logic_vector(15 downto 0);
   -- timing of level3: (c1, 1.110000ns)
signal sticky_high_3, sticky_high_3_d1 :  std_logic;
   -- timing of sticky_high_3: (c0, 0.000000ns)
signal sticky_low_3, sticky_low_3_d1 :  std_logic;
   -- timing of sticky_low_3: (c0, 0.000000ns)
signal sticky3 :  std_logic;
   -- timing of sticky3: (c1, 1.120000ns)
signal count2, count2_d1 :  std_logic;
   -- timing of count2: (c1, 1.670000ns)
signal level2, level2_d1 :  std_logic_vector(14 downto 0);
   -- timing of level2: (c1, 2.220000ns)
signal sticky_high_2 :  std_logic;
   -- timing of sticky_high_2: (c1, 1.110000ns)
signal sticky_low_2, sticky_low_2_d1 :  std_logic;
   -- timing of sticky_low_2: (c0, 0.000000ns)
signal sticky2, sticky2_d1 :  std_logic;
   -- timing of sticky2: (c1, 2.230000ns)
signal count1 :  std_logic;
   -- timing of count1: (c2, 0.480000ns)
signal level1 :  std_logic_vector(12 downto 0);
   -- timing of level1: (c2, 1.030000ns)
signal sticky_high_1, sticky_high_1_d1 :  std_logic;
   -- timing of sticky_high_1: (c1, 2.220000ns)
signal sticky_low_1, sticky_low_1_d1, sticky_low_1_d2 :  std_logic;
   -- timing of sticky_low_1: (c0, 0.000000ns)
signal sticky1 :  std_logic;
   -- timing of sticky1: (c2, 1.040000ns)
signal count0 :  std_logic;
   -- timing of count0: (c2, 1.590000ns)
signal level0 :  std_logic_vector(11 downto 0);
   -- timing of level0: (c2, 2.140000ns)
signal sticky_high_0 :  std_logic;
   -- timing of sticky_high_0: (c2, 1.030000ns)
signal sticky_low_0, sticky_low_0_d1, sticky_low_0_d2 :  std_logic;
   -- timing of sticky_low_0: (c0, 0.000000ns)
signal sticky0 :  std_logic;
   -- timing of sticky0: (c2, 2.150000ns)
signal sCount :  std_logic_vector(4 downto 0);
   -- timing of sCount: (c2, 1.590000ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            count4_d1 <=  count4;
            count4_d2 <=  count4_d1;
            level4_d1 <=  level4;
            sticky4_d1 <=  sticky4;
            count3_d1 <=  count3;
            sticky_high_3_d1 <=  sticky_high_3;
            sticky_low_3_d1 <=  sticky_low_3;
            count2_d1 <=  count2;
            level2_d1 <=  level2;
            sticky_low_2_d1 <=  sticky_low_2;
            sticky2_d1 <=  sticky2;
            sticky_high_1_d1 <=  sticky_high_1;
            sticky_low_1_d1 <=  sticky_low_1;
            sticky_low_1_d2 <=  sticky_low_1_d1;
            sticky_low_0_d1 <=  sticky_low_0;
            sticky_low_0_d2 <=  sticky_low_0_d1;
         end if;
      end process;
   level5 <= X ;
   sticky5 <= '0' ;
   count4<= '1' when level5(15 downto 0) = (15 downto 0=>'0') else '0';
   level4<= level5(15 downto 0) when count4='0' else (15 downto 0 => '0');
   sticky_high_4<= '0';
   sticky_low_4<= '0';
   sticky4<= sticky5 or sticky_high_4 when count4='0' else sticky5 or sticky_low_4;

   count3<= '1' when level4_d1(15 downto 8) = (15 downto 8=>'0') else '0';
   level3<= level4_d1(15 downto 0) when count3='0' else level4_d1(7 downto 0) & (7 downto 0 => '0');
   sticky_high_3<= '0';
   sticky_low_3<= '0';
   sticky3<= sticky4_d1 or sticky_high_3_d1 when count3='0' else sticky4_d1 or sticky_low_3_d1;

   count2<= '1' when level3(15 downto 12) = (15 downto 12=>'0') else '0';
   level2<= level3(15 downto 1) when count2='0' else level3(11 downto 0) & (2 downto 0 => '0');
   sticky_high_2<= '0'when level3(0 downto 0) = CONV_STD_LOGIC_VECTOR(0,1) else '1';
   sticky_low_2<= '0';
   sticky2<= sticky3 or sticky_high_2 when count2='0' else sticky3 or sticky_low_2_d1;

   count1<= '1' when level2_d1(14 downto 13) = (14 downto 13=>'0') else '0';
   level1<= level2_d1(14 downto 2) when count1='0' else level2_d1(12 downto 0);
   sticky_high_1<= '0'when level2(1 downto 0) = CONV_STD_LOGIC_VECTOR(0,2) else '1';
   sticky_low_1<= '0';
   sticky1<= sticky2_d1 or sticky_high_1_d1 when count1='0' else sticky2_d1 or sticky_low_1_d2;

   count0<= '1' when level1(12 downto 12) = (12 downto 12=>'0') else '0';
   level0<= level1(12 downto 1) when count0='0' else level1(11 downto 0);
   sticky_high_0<= '0'when level1(0 downto 0) = CONV_STD_LOGIC_VECTOR(0,1) else '1';
   sticky_low_0<= '0';
   sticky0<= sticky1 or sticky_high_0 when count0='0' else sticky1 or sticky_low_0_d2;

   R <= level0;
   sCount <= count4_d2 & count3_d1 & count2_d1 & count1 & count0;
   Count <= sCount;
   Sticky <= sticky0;
end architecture;

--------------------------------------------------------------------------------
--                         IntAdder_17_Freq400_uid10
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca, Florent de Dinechin (2008-2016)
--------------------------------------------------------------------------------
-- Pipeline depth: 3 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X Y Cin
-- Output signals: R
--  approx. input signal timings: X: (c3, 0.330000ns)Y: (c3, 0.950000ns)Cin: (c0, 0.000000ns)
--  approx. output signal timings: R: (c3, 2.110000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity IntAdder_17_Freq400_uid10 is
    port (clk : in std_logic;
          X : in  std_logic_vector(16 downto 0);
          Y : in  std_logic_vector(16 downto 0);
          Cin : in  std_logic;
          R : out  std_logic_vector(16 downto 0)   );
end entity;

architecture arch of IntAdder_17_Freq400_uid10 is
signal Rtmp :  std_logic_vector(16 downto 0);
   -- timing of Rtmp: (c3, 2.110000ns)
signal Cin_d1, Cin_d2, Cin_d3 :  std_logic;
   -- timing of Cin: (c0, 0.000000ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            Cin_d1 <=  Cin;
            Cin_d2 <=  Cin_d1;
            Cin_d3 <=  Cin_d2;
         end if;
      end process;
   Rtmp <= X + Y + Cin_d3;
   R <= Rtmp;
end architecture;

--------------------------------------------------------------------------------
--                            fconv16_flo_internal
--                    (Fix2FP_S_0_15_to_5_10_Freq400_uid2)
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Florent de Dinechin (2009-2026)
--------------------------------------------------------------------------------
-- Pipeline depth: 4 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: I
-- Output signals: O
--  approx. input signal timings: I: (c0, 0.000000ns)
--  approx. output signal timings: O: (c4, 0.360000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity fconv16_flo_internal is
    port (clk : in std_logic;
          I : in  std_logic_vector(15 downto 0);
          O : out  std_logic_vector(5+10+2 downto 0)   );
end entity;

architecture arch of fconv16_flo_internal is
   component IntAdder_16_Freq400_uid5 is
      port ( clk : in std_logic;
             X : in  std_logic_vector(15 downto 0);
             Y : in  std_logic_vector(15 downto 0);
             Cin : in  std_logic;
             R : out  std_logic_vector(15 downto 0)   );
   end component;

   component Normalizer_ZStk_16_12_16_Freq400_uid7 is
      port ( clk : in std_logic;
             X : in  std_logic_vector(15 downto 0);
             Count : out  std_logic_vector(4 downto 0);
             R : out  std_logic_vector(11 downto 0);
             Sticky : out  std_logic   );
   end component;

   component IntAdder_17_Freq400_uid10 is
      port ( clk : in std_logic;
             X : in  std_logic_vector(16 downto 0);
             Y : in  std_logic_vector(16 downto 0);
             Cin : in  std_logic;
             R : out  std_logic_vector(16 downto 0)   );
   end component;

signal sign, sign_d1, sign_d2, sign_d3, sign_d4 :  std_logic;
   -- timing of sign: (c0, 0.000000ns)
signal xoredI :  std_logic_vector(15 downto 0);
   -- timing of xoredI: (c0, 0.000000ns)
signal bigSign :  std_logic_vector(15 downto 0);
   -- timing of bigSign: (c0, 0.000000ns)
signal input :  std_logic_vector(15 downto 0);
   -- timing of input: (c0, 1.150000ns)
signal overflow1, overflow1_d1, overflow1_d2, overflow1_d3 :  std_logic;
   -- timing of overflow1: (c0, 0.000000ns)
signal sticky1, sticky1_d1, sticky1_d2, sticky1_d3 :  std_logic;
   -- timing of sticky1: (c0, 0.000000ns)
signal input1 :  std_logic_vector(15 downto 0);
   -- timing of input1: (c0, 1.150000ns)
signal lzc :  std_logic_vector(4 downto 0);
   -- timing of lzc: (c2, 1.590000ns)
signal mantissa, mantissa_d1 :  std_logic_vector(11 downto 0);
   -- timing of mantissa: (c2, 2.140000ns)
signal sticky2, sticky2_d1 :  std_logic;
   -- timing of sticky2: (c2, 2.150000ns)
signal sticky :  std_logic;
   -- timing of sticky: (c3, 0.400000ns)
signal lzcP, lzcP_d1 :  std_logic_vector(4 downto 0);
   -- timing of lzcP: (c2, 1.590000ns)
signal zero, zero_d1, zero_d2 :  std_logic;
   -- timing of zero: (c2, 2.140000ns)
signal exponentCorrection, exponentCorrection_d1, exponentCorrection_d2, exponentCorrection_d3 :  std_logic_vector(4 downto 0);
   -- timing of exponentCorrection: (c0, 0.000000ns)
signal exponentField :  std_logic_vector(4 downto 0);
   -- timing of exponentField: (c3, 0.330000ns)
signal MSB2Signal :  std_logic_vector(4 downto 0);
   -- timing of MSB2Signal: (c0, 0.000000ns)
signal expFrac :  std_logic_vector(15 downto 0);
   -- timing of expFrac: (c3, 0.330000ns)
signal ulp, ulp_d1 :  std_logic;
   -- timing of ulp: (c2, 2.140000ns)
signal roundbit, roundbit_d1 :  std_logic;
   -- timing of roundbit: (c2, 2.140000ns)
signal roundUp :  std_logic;
   -- timing of roundUp: (c3, 0.950000ns)
signal roundAddend :  std_logic_vector(16 downto 0);
   -- timing of roundAddend: (c3, 0.950000ns)
signal zExpFrac :  std_logic_vector(16 downto 0);
   -- timing of zExpFrac: (c3, 0.330000ns)
signal roundedExpFrac :  std_logic_vector(16 downto 0);
   -- timing of roundedExpFrac: (c3, 2.110000ns)
signal overflowInRound :  std_logic;
   -- timing of overflowInRound: (c3, 2.110000ns)
signal finalOverflow, finalOverflow_d1 :  std_logic;
   -- timing of finalOverflow: (c3, 2.110000ns)
signal finalExpFrac, finalExpFrac_d1 :  std_logic_vector(14 downto 0);
   -- timing of finalExpFrac: (c3, 2.110000ns)
signal exc :  std_logic_vector(1 downto 0);
   -- timing of exc: (c4, 0.360000ns)
signal result :  std_logic_vector(17 downto 0);
   -- timing of result: (c4, 0.360000ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            sign_d1 <=  sign;
            sign_d2 <=  sign_d1;
            sign_d3 <=  sign_d2;
            sign_d4 <=  sign_d3;
            overflow1_d1 <=  overflow1;
            overflow1_d2 <=  overflow1_d1;
            overflow1_d3 <=  overflow1_d2;
            sticky1_d1 <=  sticky1;
            sticky1_d2 <=  sticky1_d1;
            sticky1_d3 <=  sticky1_d2;
            mantissa_d1 <=  mantissa;
            sticky2_d1 <=  sticky2;
            lzcP_d1 <=  lzcP;
            zero_d1 <=  zero;
            zero_d2 <=  zero_d1;
            exponentCorrection_d1 <=  exponentCorrection;
            exponentCorrection_d2 <=  exponentCorrection_d1;
            exponentCorrection_d3 <=  exponentCorrection_d2;
            ulp_d1 <=  ulp;
            roundbit_d1 <=  roundbit;
            finalOverflow_d1 <=  finalOverflow;
            finalExpFrac_d1 <=  finalExpFrac;
         end if;
      end process;
   sign <= I(15);
   xoredI <= I when sign='0' else not I;
   bigSign <= (15 downto 1 => '0') & sign;
   negateAdder: IntAdder_16_Freq400_uid5
      port map ( clk  => clk,
                 Cin => '0',
                 X => bigSign,
                 Y => xoredI,
                 R => input);
   overflow1 <= '0';
   sticky1 <= '0';
   input1 <= input(15 downto 0);
   normer: Normalizer_ZStk_16_12_16_Freq400_uid7
      port map ( clk  => clk,
                 X => input1,
                 Count => lzc,
                 R => mantissa,
                 Sticky => sticky2);
   sticky <= sticky1_d3 or sticky2_d1;
   lzcP <= lzc;
   zero <= '1' when lzc >= CONV_STD_LOGIC_VECTOR(16,5)   else '0';
   exponentCorrection <= CONV_STD_LOGIC_VECTOR(30,5);
   exponentField <= exponentCorrection_d3-lzcP_d1;
   MSB2Signal<=CONV_STD_LOGIC_VECTOR(14,5);
   expFrac <= exponentField & (mantissa_d1(10 downto 0)) ;
   ulp <=  mantissa(1);
   roundbit <=  mantissa(0);
   roundUp <=  '1' when roundbit_d1='1' and (sticky='1' or (ulp_d1='1' and sticky='0')) else '0';
   roundAddend <= "0000000000000000" & roundUp;
   zExpFrac <= '0' & expFrac;
   roundingAdder: IntAdder_17_Freq400_uid10
      port map ( clk  => clk,
                 Cin => '0',
                 X => zExpFrac,
                 Y => roundAddend,
                 R => roundedExpFrac);
   overflowInRound <= roundedExpFrac(16);
   finalOverflow <= overflow1_d3 or overflowInRound;
   finalExpFrac <=  roundedExpFrac(15 downto 1);
   exc <=  "10" when finalOverflow_d1='1' else "00" when zero_d2='1' else "01";
   result <=  exc & sign_d4 & finalExpFrac_d1;
   O <= result;
end architecture;
