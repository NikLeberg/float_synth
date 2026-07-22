-- =============================================================================
-- File:                    fconv16_flo.vhd
-- Entity:                  fconv16_flo
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Signed to floating point converter utilizing the
--                          infinite virtual library FloPoCoLib.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fconv16_flo is
  -- fixed latency of 4
  port (
    clk : in  std_logic;
    a   : in  std_logic_vector(15 downto 0); -- signed 16-bit integer
    y   : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  );
end entity;

architecture rtl of fconv16_flo is
  signal y_internal : std_logic_vector(5+10+2 downto 0);
begin

  -- Do the actual conversion.
  fmul16_inst : entity work.fconv16_flo_internal
    port map (
      clk => clk,
      I   => a,
      O   => y_internal
    );

  -- Convert to IEEE float 16-bit (1.5.10).
  y_to_float16_inst : entity work.flofp16_to_float16
    port map (
      clk => clk,
      X   => y_internal,
      R   => y
    );

end architecture;
