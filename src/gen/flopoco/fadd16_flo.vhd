-- =============================================================================
-- File:                    fadd16_flo.vhd
-- Entity:                  fadd16_flo
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Floating point addition utilizing the infinite
--                          virtual library FloPoCoLib.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fadd16_flo is
  -- fixed latency of 7
  port (
    clk  : in  std_logic;
    a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
    y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  );
end entity;

architecture rtl of fadd16_flo is
  signal a_internal, a_ff : std_logic_vector(5+10+2 downto 0);
  signal b_internal, b_ff : std_logic_vector(5+10+2 downto 0);
  signal y_internal       : std_logic_vector(5+10+2 downto 0);
begin

  -- Convert a to internal FloPoCo float format.
  a_to_flofp_inst : entity work.float16_to_flofp16
    port map (
      clk => clk,
      X   => a,
      R   => a_internal
    );
  a_ff <= a_internal when rising_edge(clk);

  -- Convert b to internal FloPoCo float format.
  b_to_flofp_inst : entity work.float16_to_flofp16
    port map (
      clk => clk,
      X   => b,
      R   => b_internal
    );
  b_ff <= b_internal when rising_edge(clk);

  -- Do the actual addition.
  fadd16_inst : entity work.fadd16_flo_internal
    port map (
      clk => clk,
      X   => a_ff,
      Y   => b_ff,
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
