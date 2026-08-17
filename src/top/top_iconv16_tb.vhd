-- =============================================================================
-- File:                    top_iconf16_tb.vhd
-- Entity:                  top_iconf16_tb
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Toplevel testbench for floating point to integer
--                          conversion implementations.
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.float16_pkg.all;
use work.float16_type_pkg.all;

entity top_iconf16_tb is
  generic (
    N_STAGES : positive;
    VARIANT  : string
  );
end entity;

architecture sim of top_iconf16_tb is
  constant CLK_PERIOD : delay_length := 20 ns; -- 50 MHz
  signal clk, done : std_logic := '0';

  signal a, y : std_logic_vector(15 downto 0) := (others => '0');

  constant NAN : real := to_real(qnanfp);
  constant INF : real := to_real(pos_inffp);

  type test_vec_t is record
    a : real;
    y : integer;
  end record;
  type test_vec_arr_t is array (natural range<>) of test_vec_t;
  constant TEST_VEC : test_vec_arr_t := (
    -- basic functionality
    (0.0, 0),
    (1.0, 1),
    (-1.0, -1),
    (2.0, 2),
    (-2.0, -2),

    -- small integers
    (3.0, 3),
    (7.0, 7),
    (15.0, 15),
    (31.0, 31),
    (127.0, 127),
    (-128.0, -128),
    (255.0, 255),
    (512.0, 512),
    (1023.0, 1023),
    (2047.0, 2047),
    (2048.0, 2048),

    -- rounding (truncate)
    (1.0, 1),
    (0.9, 0),
    (0.5, 0),
    (0.4, 0),
    (0.0, 0),
    (-0.0, 0),
    (-0.4, 0),
    (-0.5, 0),
    (-0.9, 0),
    (-1.0, -1),

    -- overflow
    (32766.0, 32752),
    (32768.0, 32767),

    -- underflow
    (-32768.0, -32768),
    (-32769.0, -32768),

    -- nan/inf handling
    (INF, 32767),
    (-INF, -32768),
    (NAN, 32767)
  );
begin

  clk <= '0' when done else not clk after CLK_PERIOD / 2;

  dut : entity work.top
    generic map (
      OP      => "iconv",
      VARIANT => VARIANT
    )
    port map (
      clk => clk,
      a   => a,
      b   => (others => '0'),
      y   => y
    );

  stimuli : process
  begin
    wait until rising_edge(clk);

    for i in TEST_VEC'range loop
      a <= to_slv(to_float(TEST_VEC(i).a));
      wait until rising_edge(clk);
    end loop;

    wait;
  end process;

  test : process
    variable v : integer;
  begin
    wait until rising_edge(clk);

    -- initial sync
    for i in 0 to N_STAGES loop
      wait until rising_edge(clk);
    end loop;

    for i in TEST_VEC'range loop
      v := to_integer(signed(y));
      assert v = TEST_VEC(i).y
        report to_string(TEST_VEC(i).a) & " != " & to_string(TEST_VEC(i).y) &
          ", got: " & to_string(v)
        severity error;
      wait until rising_edge(clk);
    end loop;

    done <= '1';
    wait;
  end process;
end architecture;

entity top_iconv16_base_tb is end entity;
architecture sim of top_iconv16_base_tb is
begin
  dut : entity work.top_iconf16_tb generic map (2+1, "base");
end architecture;

entity top_iconv16_opt_tb is end entity;
architecture sim of top_iconv16_opt_tb is
begin
  dut : entity work.top_iconf16_tb generic map (2+1, "opt");
end architecture;

entity top_iconv16_flo_tb is end entity;
architecture sim of top_iconv16_flo_tb is
begin
  dut : entity work.top_iconf16_tb generic map (2+1, "flopoco");
end architecture;
