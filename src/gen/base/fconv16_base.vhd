library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity fconv16_base is
  generic (
    N_STAGES: positive := 3
  );
  port (
    clk: in std_logic;
    a: in std_logic_vector (15 downto 0);
    y: out std_logic_vector (15 downto 0)
  );
end entity;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

architecture rtl of fconv16_base is
  signal wrap_clk: std_logic;
  subtype typ_wrap_a is std_logic_vector (15 downto 0);
  signal wrap_a: typ_wrap_a;
  subtype typ_wrap_y is std_logic_vector (15 downto 0);
  signal wrap_y: typ_wrap_y;
  signal res : std_logic_vector (15 downto 0);
  signal ffy : std_logic_vector (47 downto 0);
  signal n20 : std_logic;
  signal n22 : std_logic;
  signal n23 : std_logic_vector (15 downto 0);
  signal n26 : std_logic;
  signal n27 : std_logic;
  signal n29 : std_logic_vector (4 downto 0);
  signal n30 : std_logic;
  signal n31 : std_logic;
  signal n33 : std_logic_vector (4 downto 0);
  signal n34 : std_logic;
  signal n35 : std_logic;
  signal n37 : std_logic_vector (4 downto 0);
  signal n38 : std_logic;
  signal n39 : std_logic;
  signal n41 : std_logic_vector (4 downto 0);
  signal n42 : std_logic;
  signal n43 : std_logic;
  signal n45 : std_logic_vector (4 downto 0);
  signal n46 : std_logic;
  signal n47 : std_logic;
  signal n49 : std_logic_vector (4 downto 0);
  signal n50 : std_logic;
  signal n51 : std_logic;
  signal n53 : std_logic_vector (4 downto 0);
  signal n54 : std_logic;
  signal n55 : std_logic;
  signal n57 : std_logic_vector (4 downto 0);
  signal n58 : std_logic;
  signal n59 : std_logic;
  signal n61 : std_logic_vector (4 downto 0);
  signal n62 : std_logic;
  signal n63 : std_logic;
  signal n65 : std_logic_vector (4 downto 0);
  signal n66 : std_logic;
  signal n67 : std_logic;
  signal n69 : std_logic_vector (4 downto 0);
  signal n70 : std_logic;
  signal n71 : std_logic;
  signal n73 : std_logic_vector (4 downto 0);
  signal n74 : std_logic;
  signal n75 : std_logic;
  signal n77 : std_logic_vector (4 downto 0);
  signal n78 : std_logic;
  signal n79 : std_logic;
  signal n81 : std_logic_vector (4 downto 0);
  signal n82 : std_logic;
  signal n83 : std_logic;
  signal n85 : std_logic_vector (4 downto 0);
  signal n86 : std_logic;
  signal n87 : std_logic;
  signal n89 : std_logic_vector (4 downto 0);
  signal n92 : std_logic_vector (7 downto 0);
  signal n95 : std_logic;
  constant n97 : std_logic_vector (15 downto 0) := "0111110000000000";
  signal n98 : std_logic_vector (14 downto 0);
  signal n99 : std_logic_vector (31 downto 0);
  signal n101 : std_logic_vector (31 downto 0);
  signal n102 : std_logic_vector (30 downto 0);
  signal n103 : std_logic_vector (15 downto 0);
  signal n104 : std_logic_vector (9 downto 0);
  signal n124 : std_logic;
  signal n126 : std_logic_vector (4 downto 0);
  signal n128 : std_logic_vector (9 downto 0);
  signal n130 : std_logic_vector (9 downto 0);
  signal n131 : std_logic_vector (4 downto 0);
  signal n132 : std_logic;
  signal n133 : std_logic_vector (9 downto 0);
  signal n135 : std_logic_vector (4 downto 0);
  signal n136 : std_logic;
  signal n137 : std_logic;
  signal n138 : std_logic_vector (3 downto 0);
  signal n139 : std_logic_vector (4 downto 0);
  signal n140 : std_logic_vector (15 downto 0);
  signal n141 : std_logic_vector (15 downto 0);
  signal n142 : std_logic_vector (15 downto 0);
  signal n158 : std_logic_vector (15 downto 0);
  signal n188 : std_logic_vector (31 downto 0);
  signal n189 : std_logic_vector (47 downto 0);
  signal n192 : std_logic_vector (15 downto 0);
  signal n204 : std_logic_vector (47 downto 0) := "000000000000000000000000000000000000000000000000";
begin
  wrap_clk <= clk;
  wrap_a <= typ_wrap_a(a);
  y <= std_logic_vector(wrap_y);
  wrap_y <= n192;
  -- ../src/fconv16.vhd:30:10
  res <= n158; -- (isignal)
  -- ../src/fconv16.vhd:31:10
  ffy <= n204; -- (isignal)
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:17
  n20 <= '1' when wrap_a = "0000000000000000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2799:27
  n22 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2800:27
  n23 <= std_logic_vector(abs signed (wrap_a));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n26 <= n23 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n27 <= '1' when n26 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n29 <= "11111" when n27 = '0' else "00000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n30 <= n23 (1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n31 <= '1' when n30 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n33 <= n29 when n31 = '0' else "00001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n34 <= n23 (2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n35 <= '1' when n34 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n37 <= n33 when n35 = '0' else "00010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n38 <= n23 (3);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n39 <= '1' when n38 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n41 <= n37 when n39 = '0' else "00011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n42 <= n23 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n43 <= '1' when n42 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n45 <= n41 when n43 = '0' else "00100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n46 <= n23 (5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n47 <= '1' when n46 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n49 <= n45 when n47 = '0' else "00101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n50 <= n23 (6);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n51 <= '1' when n50 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n53 <= n49 when n51 = '0' else "00110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n54 <= n23 (7);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n55 <= '1' when n54 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n57 <= n53 when n55 = '0' else "00111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n58 <= n23 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n59 <= '1' when n58 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n61 <= n57 when n59 = '0' else "01000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n62 <= n23 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n63 <= '1' when n62 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n65 <= n61 when n63 = '0' else "01001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n66 <= n23 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n67 <= '1' when n66 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n69 <= n65 when n67 = '0' else "01010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n70 <= n23 (11);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n71 <= '1' when n70 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n73 <= n69 when n71 = '0' else "01011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n74 <= n23 (12);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n75 <= '1' when n74 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n77 <= n73 when n75 = '0' else "01100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n78 <= n23 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n79 <= '1' when n78 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n81 <= n77 when n79 = '0' else "01101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n82 <= n23 (14);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n83 <= '1' when n82 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n85 <= n81 when n83 = '0' else "01110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n86 <= n23 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n87 <= '1' when n86 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28
  n89 <= n85 when n87 = '0' else "01111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:16
  n92 <= std_logic_vector (resize (signed (n89), 8));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:16
  n95 <= '1' when unsigned (n92) > unsigned'("00001111") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2773:14
  n98 <= n97 (14 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:54
  n99 <= std_logic_vector (resize (signed (n89), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:53
  n101 <= std_logic_vector (unsigned'("00000000000000000000000000001111") - unsigned (n99));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:41
  n102 <= n101 (30 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:20
  n103 <= std_logic_vector (shift_left (unsigned (n23), to_integer (unsigned (n102))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2811:28
  n104 <= n103 (14 downto 5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8
  n124 <= '1' when n104 = (9 downto 0 => '1') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29
  n126 <= std_logic_vector (unsigned (n89) + unsigned'("00001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29
  n128 <= std_logic_vector (unsigned (n104) + unsigned'("0000000001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5
  n130 <= n128 when n124 = '0' else "0000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11
  n131 <= n89 when n132 = '0' else n126;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11
  n132 <= n124 and '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11
  n133 <= n104 when std_logic'('0') = '0' else n130;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2834:32
  n135 <= std_logic_vector (unsigned (n131) - unsigned'("00001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:56
  n136 <= n135 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:47
  n137 <= not n136;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14
  n138 <= n135 (3 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14
  n139 <= n137 & n138;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7
  n140 <= n22 & n139 & n133;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7
  n141 <= n22 & n98;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7
  n142 <= n140 when n95 = '0' else n141;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:5
  n158 <= n142 when n20 = '0' else "0000000000000000";
  -- ../src/fconv16.vhd:35:13
  n188 <= ffy (31 downto 0);
  -- ../src/fconv16.vhd:35:37
  n189 <= n188 & res;
  -- ../src/fconv16.vhd:36:20
  n192 <= ffy (47 downto 32);
  -- ../src/fconv16.vhd:35:3
  process (wrap_clk)
  begin
    if rising_edge (wrap_clk) then
      n204 <= n189;
    end if;
  end process;
end rtl;
