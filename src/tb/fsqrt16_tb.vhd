-- =============================================================================
-- File:                    fsqrt16_tb.vhd
-- Entity:                  fsqrt16_tb
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Testbench for floating point square root with
--                          generic pipeline depth.
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.float16_pkg.all;
use work.float16_type_pkg.all;

entity fsqrt16_tb is
  generic (
    N_STAGES : positive := 1
  );
end entity;

architecture sim of fsqrt16_tb is
  constant CLK_PERIOD : delay_length := 20 ns; -- 50 MHz
  signal clk, done : std_logic := '0';

  signal a, y : std_logic_vector(15 downto 0) := (others => '0');

  type test_vec_t is record
    a, y : real;
  end record;
  type test_vec_arr_t is array (natural range<>) of test_vec_t;
  constant TEST_VEC : test_vec_arr_t := (
    -- basic functionality
    ( 1.0, 1.0),
    ( 4.0, 2.0),
    ( 9.0, 3.0),
    (16.0, 4.0)
  );
begin

  clk <= '0' when done else not clk after CLK_PERIOD / 2;

  dut : entity work.fsqrt16
    generic map (
      N_STAGES => N_STAGES
    )
    port map (
      clk => clk,
      a   => a,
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
    variable v : real;
  begin
    wait until rising_edge(clk);

    -- initial sync
    for i in 0 to N_STAGES loop
      wait until rising_edge(clk);
    end loop;

    for i in TEST_VEC'range loop
      v := to_real(to_float(y));
      assert v = TEST_VEC(i).y
        report "sqrt(" & to_string(TEST_VEC(i).a) & ") != " &
          to_string(TEST_VEC(i).y) & ", got: " & to_string(v)
        severity error;
      wait until rising_edge(clk);
    end loop;

    done <= '1';
    wait;
  end process;
end architecture;

entity fsqrt16_1_tb is end entity;
architecture sim of fsqrt16_1_tb is
begin
  dut : entity work.fsqrt16_tb generic map (1);
end architecture;

entity fsqrt16_4_tb is end entity;
architecture sim of fsqrt16_4_tb is
begin
  dut : entity work.fsqrt16_tb generic map (4);
end architecture;

entity fsqrt16_12_tb is end entity;
architecture sim of fsqrt16_12_tb is
begin
  dut : entity work.fsqrt16_tb generic map (12);
end architecture;
