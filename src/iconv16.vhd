-- =============================================================================
-- File:                    iconv16.vhd
-- Entity:                  iconv16
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Floating point to signed converter utilizing the
--                          VHDL2008 float_pkg and relying on register retiming.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity iconv16 is
  generic (
    N_STAGES : positive := 1  -- number of pipeline stages
  );
  port (
    clk : in  std_logic;
    a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
    y   : out std_logic_vector(15 downto 0)  -- signed 16-bit integer
  );
end entity;

architecture rtl of iconv16 is
  use work.float16_pkg.all;
  type signed_arr is array (natural range<>) of signed;

  signal res : signed(15 downto 0) := (others => '0');
  signal ffy : signed_arr(N_STAGES - 1 downto 0)(15 downto 0) := (others => (others => '0'));
begin

  res <= to_signed(to_float(a), res'length);
  ffy <= ffy(ffy'left - 1 downto 0) & res when rising_edge(clk);
  y   <= std_logic_vector(ffy(ffy'left));

end architecture;
