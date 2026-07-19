-- =============================================================================
-- File:                    fmul16.vhd
-- Entity:                  fmul16
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Floating point multiplication utilizing the VHDL2008
--                          float_pkg and relying on register retiming.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fmul16 is
  generic (
    N_PRE_STAGES  : positive := 1; -- number of pipeline stages before the multiply
    N_POST_STAGES : positive := 1  -- number of pipeline stages after the multiply
  );
  port (
    clk  : in  std_logic;
    a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
    y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  );
end entity;

architecture rtl of fmul16 is
  use work.float16_pkg.all;
  use work.float16_type_pkg.all;

  signal ffa : float16_arr(N_PRE_STAGES - 1 downto 0) := (others => (others => '0'));
  signal ffb : float16_arr(N_PRE_STAGES - 1 downto 0) := (others => (others => '0'));

  signal res : float16 := (others => '0');

  signal ffy : float16_arr(N_POST_STAGES - 1 downto 0) := (others => (others => '0'));
begin

  process (clk) is
  begin
    if rising_edge(clk) then
      -- input stages
      ffa <= ffa(ffa'left - 1 downto 0) & to_float(a);
      ffb <= ffb(ffb'left - 1 downto 0) & to_float(b);
      -- output stages
      ffy <= ffy(ffy'left - 1 downto 0) & res;
    end if;
  end process;

  res <= ffa(ffa'left) * ffb(ffb'left);
  y   <= to_slv(ffy(ffy'left));

end architecture;
