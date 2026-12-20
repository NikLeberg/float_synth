-- =============================================================================
-- File:                    top.vhd
-- Entity:                  top
-- Author:                  Niklaus Leuenberger <@NikLeberg>
-- SPDX-License-Identifier: MIT
-- Description:             Toplevel entity. Using various floating point
--                          arithmetic operations and testing different
--                          implementations.
-- Note:                    Float representation is 16-bit (1.5.10).
-- =============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top is
  generic (
    OP      : string; -- operation to implement, select: fconv, fadd, fmul, fdiv, fsqrt, iconv
    VARIANT : string  -- implementation variant, select: base, opt, altera, flopoco
  );
  port (
    clk  : in  std_logic;
    a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
    y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  );
end entity;

architecture rtl of top is

  -- declare base verilog modules
  component fconv16_base is
    port (
      clk : in  std_logic;
      a   : in  std_logic_vector(15 downto 0); -- signed 16-bit integer
      y   : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  component fadd16_base is
    port (
      clk  : in  std_logic;
      a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  component fmul16_base is
    port (
      clk  : in  std_logic;
      a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  component fdiv16_base is
    port (
      clk  : in  std_logic;
      a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  -- component fsqrt16_base is
  --   port (
  --     clk : in  std_logic;
  --     a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
  --     y   : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  --   );
  -- end component;
  component iconv16_base is
    port (
      clk : in  std_logic;
      a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y   : out std_logic_vector(15 downto 0)  -- signed 16-bit integer
    );
  end component;

  -- declare optimized verilog modules
  component fconv16_opt is
    port (
      clk : in  std_logic;
      a   : in  std_logic_vector(15 downto 0); -- signed 16-bit integer
      y   : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  component fadd16_opt is
    port (
      clk  : in  std_logic;
      a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  component fmul16_opt is
    port (
      clk  : in  std_logic;
      a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  component fdiv16_opt is
    port (
      clk  : in  std_logic;
      a, b : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y    : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
    );
  end component;
  -- component fsqrt16_opt is
  --   port (
  --     clk : in  std_logic;
  --     a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
  --     y   : out std_logic_vector(15 downto 0)  -- float 16-bit (1.5.10)
  --   );
  -- end component;
  component iconv16_opt is
    port (
      clk : in  std_logic;
      a   : in  std_logic_vector(15 downto 0); -- float 16-bit (1.5.10)
      y   : out std_logic_vector(15 downto 0)  -- signed 16-bit integer
    );
  end component;

  -- declare altera megawizard entities
  component fconv16_alt is
    port (
      clk    : in  std_logic;
      areset : in  std_logic;
      a      : in  std_logic_vector(15 downto 0);
      q      : out std_logic_vector(15 downto 0)
    );
  end component;
  component fadd16_alt is
    port (
      clk    : in  std_logic;
      areset : in  std_logic;
      a, b   : in  std_logic_vector(15 downto 0);
      q      : out std_logic_vector(15 downto 0)
    );
  end component;
  component fmul16_alt is
    port (
      clk    : in  std_logic;
      areset : in  std_logic;
      a, b   : in  std_logic_vector(15 downto 0);
      q      : out std_logic_vector(15 downto 0)
    );
  end component;
  component fdiv16_alt is
    port (
      clk    : in  std_logic;
      areset : in  std_logic;
      a, b   : in  std_logic_vector(15 downto 0);
      q      : out std_logic_vector(15 downto 0)
    );
  end component;
  component fsqrt16_alt is
    port (
      clk    : in  std_logic;
      areset : in  std_logic;
      a      : in  std_logic_vector(15 downto 0);
      q      : out std_logic_vector(15 downto 0)
    );
  end component;
  component iconv16_alt is
    port (
      clk    : in  std_logic;
      areset : in  std_logic;
      a      : in  std_logic_vector(15 downto 0);
      q      : out std_logic_vector(15 downto 0)
    );
  end component;

  signal aff, bff : std_logic_vector(15 downto 0) := (others => '0');

begin

  process (clk) is
  begin
    if rising_edge(clk) then
      aff <= a;
      bff <= b;
    end if;
  end process;

  gen_fconv : if OP = "fconv" generate
    gen_variant : if VARIANT = "base" generate
      fconv_inst : fconv16_base
        port map (clk => clk, a => aff, y => y);

    elsif VARIANT = "opt" generate
      fconv_inst : fconv16_opt
        port map (clk => clk, a => aff, y => y);

    elsif VARIANT = "altera" generate
      fconv_inst : fconv16_alt
        port map (clk => clk, areset => '0', a => aff, q => y);

    elsif VARIANT = "flopoco" generate
      fconv_inst : entity work.fconv16_flo
        port map (clk => clk, a => aff, y => y);

    end generate;
  end generate;

  gen_fadd : if OP = "fadd" generate
    gen_variant : if VARIANT = "base" generate
      fadd_inst : fadd16_base
        port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "opt" generate
      fadd_inst : fadd16_opt
        port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "altera" generate
      fadd_inst : fadd16_alt
        port map (clk => clk, areset => '0', a => aff, b => bff, q => y);

    elsif VARIANT = "flopoco" generate
      fadd_inst : entity work.fadd16_flo
        port map (clk => clk, a => aff, b => bff, y => y);

    end generate;
  end generate;

  gen_fmul : if OP = "fmul" generate
    gen_variant : if VARIANT = "base" generate
      fmul_inst : fmul16_base
        port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "opt" generate
      fmul_inst : fmul16_opt
        port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "altera" generate
      fmul_inst : fmul16_alt
        port map (clk => clk, areset => '0', a => aff, b => bff, q => y);

    elsif VARIANT = "flopoco" generate
      fmul_inst : entity work.fmul16_flo
        port map (clk => clk, a => aff, b => bff, y => y);

    end generate;
  end generate;

  gen_fdiv : if OP = "fdiv" generate
    gen_variant : if VARIANT = "base" generate
      fdiv_inst : fdiv16_base
        port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "opt" generate
      fdiv_inst : fdiv16_opt
        port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "altera" generate
      fdiv_inst : fdiv16_alt
        port map (clk => clk, areset => '0', a => aff, b => bff, q => y);

    elsif VARIANT = "flopoco" generate
      assert false report "not implemented" severity failure;
    --   fdiv_inst : entity work.fdiv16_flo
    --     port map (clk => clk, a => aff, b => bff, y => y);

    end generate;
  end generate;

  gen_sqrt : if OP = "fsqrt" generate
    gen_variant : if VARIANT = "base" generate
      assert false report "not implemented" severity failure;
      -- fsqrt_inst : fsqrt16_base
      --   port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "opt" generate
      assert false report "not implemented" severity failure;
      -- fsqrt_inst : fsqrt16_opt
      --   port map (clk => clk, a => aff, b => bff, y => y);

    elsif VARIANT = "altera" generate
      fsqrt_inst : fsqrt16_alt
        port map (clk => clk, areset => '0', a => aff, q => y);

    elsif VARIANT = "flopoco" generate
      fsqrt_inst : entity work.fsqrt16_flo
        port map (clk => clk, a => aff, y => y);

    end generate;
  end generate;

  gen_iconv : if OP = "iconv" generate
    gen_variant : if VARIANT = "base" generate
      iconv_inst : iconv16_base
        port map (clk => clk, a => aff, y => y);

    elsif VARIANT = "opt" generate
      iconv_inst : iconv16_opt
        port map (clk => clk, a => aff, y => y);

    elsif VARIANT = "altera" generate
      iconv_inst : iconv16_alt
        port map (clk => clk, areset => '0', a => aff, q => y);

    elsif VARIANT = "flopoco" generate
      iconv_inst : entity work.iconv16_flo
        port map (clk => clk, a => aff, y => y);

    end generate;
  end generate;

end architecture;
