--------------------------------------------------------------------------------
--                          IntAdder_12_Freq400_uid4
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
--  approx. output signal timings: R: (c0, 1.110000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity IntAdder_12_Freq400_uid4 is
    port (clk : in std_logic;
          X : in  std_logic_vector(11 downto 0);
          Y : in  std_logic_vector(11 downto 0);
          Cin : in  std_logic;
          R : out  std_logic_vector(11 downto 0)   );
end entity;

architecture arch of IntAdder_12_Freq400_uid4 is
signal Rtmp :  std_logic_vector(11 downto 0);
   -- timing of Rtmp: (c0, 1.110000ns)
begin
   Rtmp <= X + Y + Cin;
   R <= Rtmp;
end architecture;

--------------------------------------------------------------------------------
--                   RightShifter12_by_max_15_Freq400_uid6
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Bogdan Pasca (2008-2011), Florent de Dinechin (2008-2019)
--------------------------------------------------------------------------------
-- Pipeline depth: 1 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X S padBit
-- Output signals: R
--  approx. input signal timings: X: (c0, 1.110000ns)S: (c0, 1.050000ns)padBit: (c0, 0.000000ns)
--  approx. output signal timings: R: (c1, 0.556154ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity RightShifter12_by_max_15_Freq400_uid6 is
    port (clk : in std_logic;
          X : in  std_logic_vector(11 downto 0);
          S : in  std_logic_vector(3 downto 0);
          padBit : in  std_logic;
          R : out  std_logic_vector(15 downto 0)   );
end entity;

architecture arch of RightShifter12_by_max_15_Freq400_uid6 is
signal ps, ps_d1 :  std_logic_vector(3 downto 0);
   -- timing of ps: (c0, 1.050000ns)
signal level0 :  std_logic_vector(11 downto 0);
   -- timing of level0: (c0, 1.110000ns)
signal level1 :  std_logic_vector(12 downto 0);
   -- timing of level1: (c0, 1.110000ns)
signal level2 :  std_logic_vector(14 downto 0);
   -- timing of level2: (c0, 1.890769ns)
signal level3, level3_d1 :  std_logic_vector(18 downto 0);
   -- timing of level3: (c0, 1.890769ns)
signal level4 :  std_logic_vector(26 downto 0);
   -- timing of level4: (c1, 0.556154ns)
signal padBit_d1 :  std_logic;
   -- timing of padBit: (c0, 0.000000ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            ps_d1 <=  ps;
            level3_d1 <=  level3;
            padBit_d1 <=  padBit;
         end if;
      end process;
   ps<= S;
   level0<= X;
   level1 <=  (0 downto 0 => padBit) & level0 when ps(0) = '1' else    level0 & (0 downto 0 => '0');
   level2 <=  (1 downto 0 => padBit) & level1 when ps(1) = '1' else    level1 & (1 downto 0 => '0');
   level3 <=  (3 downto 0 => padBit) & level2 when ps(2) = '1' else    level2 & (3 downto 0 => '0');
   level4 <=  (7 downto 0 => padBit_d1) & level3_d1 when ps_d1(3) = '1' else    level3_d1 & (7 downto 0 => '0');
   R <= level4(26 downto 11);
end architecture;

--------------------------------------------------------------------------------
--                            iconv16_flo_internal
--                     (FP2Fix_5_10_15_0_T_Freq400_uid2)
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: Fabrizio Ferrandi, Florent de Dinechin (2012-2023)
--------------------------------------------------------------------------------
-- Pipeline depth: 1 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X
-- Output signals: R ov
--  approx. input signal timings: X: (c0, 0.000000ns)
--  approx. output signal timings: R: (c1, 0.556154ns)ov: (c0, 1.050000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity iconv16_flo_internal is
    port (clk : in std_logic;
          X : in  std_logic_vector(5+10+2 downto 0);
          R : out  std_logic_vector(15 downto 0);
          ov : out  std_logic   );
end entity;

architecture arch of iconv16_flo_internal is
   component IntAdder_12_Freq400_uid4 is
      port ( clk : in std_logic;
             X : in  std_logic_vector(11 downto 0);
             Y : in  std_logic_vector(11 downto 0);
             Cin : in  std_logic;
             R : out  std_logic_vector(11 downto 0)   );
   end component;

   component RightShifter12_by_max_15_Freq400_uid6 is
      port ( clk : in std_logic;
             X : in  std_logic_vector(11 downto 0);
             S : in  std_logic_vector(3 downto 0);
             padBit : in  std_logic;
             R : out  std_logic_vector(15 downto 0)   );
   end component;

signal exn :  std_logic_vector(1 downto 0);
   -- timing of exn: (c0, 0.000000ns)
signal sign :  std_logic;
   -- timing of sign: (c0, 0.000000ns)
signal exponentField :  std_logic_vector(4 downto 0);
   -- timing of exponentField: (c0, 0.000000ns)
signal zero, zero_d1 :  std_logic;
   -- timing of zero: (c0, 0.000000ns)
signal infNaN :  std_logic;
   -- timing of infNaN: (c0, 0.000000ns)
signal mantissa :  std_logic_vector(10 downto 0);
   -- timing of mantissa: (c0, 0.000000ns)
signal xoredMantissa :  std_logic_vector(11 downto 0);
   -- timing of xoredMantissa: (c0, 0.000000ns)
signal bigZero :  std_logic_vector(11 downto 0);
   -- timing of bigZero: (c0, 0.000000ns)
signal signedMantissa :  std_logic_vector(11 downto 0);
   -- timing of signedMantissa: (c0, 1.110000ns)
signal shiftVal :  std_logic_vector(5 downto 0);
   -- timing of shiftVal: (c0, 1.050000ns)
signal overflow :  std_logic;
   -- timing of overflow: (c0, 1.050000ns)
signal underflow :  std_logic;
   -- timing of underflow: (c0, 1.050000ns)
signal shiftValShort :  std_logic_vector(3 downto 0);
   -- timing of shiftValShort: (c0, 1.050000ns)
signal minusTwoToMSB, minusTwoToMSB_d1 :  std_logic;
   -- timing of minusTwoToMSB: (c0, 0.000000ns)
signal fixedPointVal :  std_logic_vector(15 downto 0);
   -- timing of fixedPointVal: (c1, 0.556154ns)
begin
   process(clk)
      begin
         if clk'event and clk = '1' then
            zero_d1 <=  zero;
            minusTwoToMSB_d1 <=  minusTwoToMSB;
         end if;
      end process;
   exn <= X(17 downto 16);
   sign <= X(15);
   exponentField <= X(14 downto 10);
   zero <= '1' when exn="00" else '0';
   infNaN <= '1' when exn(1)='1' else '0';
   mantissa <=  '1' & X(9 downto 0);
   xoredMantissa <= (11 downto 0 => sign) xor '0' & mantissa;
   bigZero <= "000000000000";
   negAdder: IntAdder_12_Freq400_uid4
      port map ( clk  => clk,
                 Cin => sign,
                 X => xoredMantissa,
                 Y => bigZero,
                 R => signedMantissa);
   shiftVal <= "011101"- ('0'&exponentField); -- shift right
   overflow <= shiftVal(5); --sign bit
   underflow <= '1' when signed(shiftVal) > 15 else '0'; 
   shiftValShort <= "1111" when (underflow or zero)='1' else shiftVal(3 downto 0);
   minusTwoToMSB <= '1'  when X(17 downto 0)="011111100000000000" else '0'; -- -2^MSB
   FXP_shifter: RightShifter12_by_max_15_Freq400_uid6
      port map ( clk  => clk,
                 S => shiftValShort,
                 X => signedMantissa,
                 padBit => sign,
                 R => fixedPointVal);
   R <= minusTwoToMSB_d1 & "000000000000000" when (zero_d1 or minusTwoToMSB_d1) ='1'  
       else fixedPointVal;
   ov <= ((not zero) and (infNaN or overflow)) and (not minusTwoToMSB);
end architecture;
