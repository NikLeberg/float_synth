--------------------------------------------------------------------------------
--                             flofp16_to_float16
--                   (OutputIEEE_5_10_to_5_10_Freq400_uid2)
-- VHDL generated for DummyFPGA @ 400MHz
-- This operator is part of the Infinite Virtual Library FloPoCoLib
-- All rights reserved 
-- Authors: F. Ferrandi  (2009-2012)
--------------------------------------------------------------------------------
-- Pipeline depth: 0 cycles
-- Clock period (ns): 2.5
-- Target frequency (MHz): 400
-- Input signals: X
-- Output signals: R
--  approx. input signal timings: X: (c0, 0.000000ns)
--  approx. output signal timings: R: (c0, 0.100000ns)

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
library std;
use std.textio.all;
library work;

entity flofp16_to_float16 is
    port (clk : in std_logic;
          X : in  std_logic_vector(5+10+2 downto 0);
          R : out  std_logic_vector(15 downto 0)   );
end entity;

architecture arch of flofp16_to_float16 is
signal fracX :  std_logic_vector(9 downto 0);
   -- timing of fracX: (c0, 0.000000ns)
signal exnX :  std_logic_vector(1 downto 0);
   -- timing of exnX: (c0, 0.000000ns)
signal expX :  std_logic_vector(4 downto 0);
   -- timing of expX: (c0, 0.000000ns)
signal sX :  std_logic;
   -- timing of sX: (c0, 0.050000ns)
signal expZero :  std_logic;
   -- timing of expZero: (c0, 0.050000ns)
signal fracR :  std_logic_vector(9 downto 0);
   -- timing of fracR: (c0, 0.100000ns)
signal expR :  std_logic_vector(4 downto 0);
   -- timing of expR: (c0, 0.050000ns)
begin
   fracX  <= X(9 downto 0);
   exnX  <= X(17 downto 16);
   expX  <= X(14 downto 10);
   sX  <= X(15) when (exnX = "01" or exnX = "10" or exnX = "00") else '0';
   expZero  <= '1' when expX = (4 downto 0 => '0') else '0';
   -- since we have one more exponent value than IEEE (field 0...0, value emin-1),
   -- we can represent subnormal numbers whose mantissa field begins with a 1
   fracR <= 
      "0000000000" when (exnX = "00") else
      '1' & fracX(9 downto 1) & "" when (expZero = '1' and exnX = "01") else
      fracX  & "" when (exnX = "01") else
      "000000000" & exnX(0);
   expR <=  
      (4 downto 0 => '0') when (exnX = "00") else
      expX when (exnX = "01") else 
      (4 downto 0 => '1');
   R <= sX & expR & fracR; 
end architecture;
