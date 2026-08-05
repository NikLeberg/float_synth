-- =============================================================================
-- File:                    fsqrt16_flo.vhd
-- Entity:                  fsqrt16_flo
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Floating point square root utilizing the infinite
--                          virtual library FloPoCoLib.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fsqrt16_flo is
  -- fixed latency of 5
  port (
    clk : in  std_logic;
    a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
    y   : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  );
end entity;

architecture rtl of fsqrt16_flo is
  signal a_internal, y_internal : std_logic_vector(5+10+2 downto 0);
begin

  -- Convert a to internal FloPoCo float format.
  a_to_flofp_inst : entity work.float16_to_flofp16
    port map (
      clk => clk,
      X   => a,
      R   => a_internal
    );

  -- Do the actual square root.
  fsqrt16_inst : entity work.fsqrt16_flo_internal
    port map (
      clk => clk,
      X   => a_internal,
      R   => y_internal
    );

  -- Convert back to IEEE float 16-bit (1.5.10).
  y_to_float16_inst : entity work.flofp16_to_float16
    port map (
      clk => clk,
      X   => y_internal,
      R   => y
    );

end architecture;
