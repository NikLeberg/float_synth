-- =============================================================================
-- File:                    iconv16_flo.vhd
-- Entity:                  iconv16_flo
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Floating point to signed converter utilizing the
--                          infinite virtual library FloPoCoLib.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity iconv16_flo is
  -- fixed latency of 2
  port (
    clk : in  std_logic;
    a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
    y   : out std_logic_vector(15 downto 0)  -- signed 16-bit integer
  );
end entity;

architecture rtl of iconv16_flo is
  signal a_internal, a_ff : std_logic_vector(5+10+2 downto 0);
begin

  -- Convert to internal FloPoCo float format.
  a_to_flofp_inst : entity work.float16_to_flofp16
    port map (
      clk => clk,
      X   => a,
      R   => a_internal
    );
  a_ff <= a_internal when rising_edge(clk);

  -- Do the actual conversion.
  fmul16_inst : entity work.iconv16_flo_internal
    port map (
      clk => clk,
      X   => a_ff,
      R   => y,
      ov  => open
    );

end architecture;
