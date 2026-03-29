library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity fmul16_base is
  generic (
    N_STAGES: positive := 3
  );
  port (
    clk: in std_logic;
    a, b: in std_logic_vector (15 downto 0);
    y: out std_logic_vector (15 downto 0)
  );
end entity;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

architecture rtl of fmul16_base is
  signal wrap_clk: std_logic;
  subtype typ_wrap_a is std_logic_vector (15 downto 0);
  signal wrap_a: typ_wrap_a;
  subtype typ_wrap_b is std_logic_vector (15 downto 0);
  signal wrap_b: typ_wrap_b;
  subtype typ_wrap_y is std_logic_vector (15 downto 0);
  signal wrap_y: typ_wrap_y;
  signal res : std_logic_vector (15 downto 0);
  signal ffy : std_logic_vector (47 downto 0);
  signal n73 : std_logic_vector (4 downto 0);
  signal n74 : std_logic;
  signal n75 : std_logic;
  signal n77 : std_logic_vector (9 downto 0);
  signal n89 : std_logic;
  signal n90 : std_logic;
  signal n91 : std_logic;
  signal n92 : std_logic;
  signal n95 : std_logic_vector (3 downto 0);
  signal n96 : std_logic;
  signal n97 : std_logic;
  signal n100 : std_logic_vector (3 downto 0);
  signal n101 : std_logic_vector (3 downto 0);
  signal n102 : std_logic;
  signal n103 : std_logic;
  signal n106 : std_logic_vector (3 downto 0);
  signal n107 : std_logic_vector (3 downto 0);
  signal n108 : std_logic_vector (3 downto 0);
  signal n140 : std_logic_vector (4 downto 0);
  signal n141 : std_logic;
  signal n142 : std_logic;
  signal n144 : std_logic_vector (9 downto 0);
  signal n156 : std_logic;
  signal n157 : std_logic;
  signal n158 : std_logic;
  signal n159 : std_logic;
  signal n162 : std_logic_vector (3 downto 0);
  signal n163 : std_logic;
  signal n164 : std_logic;
  signal n167 : std_logic_vector (3 downto 0);
  signal n168 : std_logic_vector (3 downto 0);
  signal n169 : std_logic;
  signal n170 : std_logic;
  signal n173 : std_logic_vector (3 downto 0);
  signal n174 : std_logic_vector (3 downto 0);
  signal n175 : std_logic_vector (3 downto 0);
  signal n178 : std_logic;
  signal n180 : std_logic;
  signal n181 : std_logic;
  signal n183 : std_logic;
  signal n185 : std_logic;
  signal n186 : std_logic;
  signal n188 : std_logic;
  signal n189 : std_logic;
  signal n191 : std_logic;
  signal n192 : std_logic;
  signal n195 : std_logic;
  signal n197 : std_logic;
  signal n198 : std_logic;
  signal n200 : std_logic;
  signal n202 : std_logic;
  signal n203 : std_logic;
  signal n204 : std_logic;
  signal n206 : std_logic;
  signal n208 : std_logic;
  signal n209 : std_logic;
  signal n211 : std_logic;
  signal n213 : std_logic;
  signal n214 : std_logic;
  signal n215 : std_logic;
  signal n216 : std_logic;
  signal n219 : std_logic;
  signal n221 : std_logic;
  signal n222 : std_logic;
  signal n224 : std_logic;
  signal n225 : std_logic;
  signal n227 : std_logic;
  signal n228 : std_logic;
  signal n230 : std_logic;
  signal n231 : std_logic;
  signal n232 : std_logic;
  constant n233 : std_logic_vector (15 downto 0) := "0111110000000000";
  signal n234 : std_logic_vector (14 downto 0);
  signal n235 : std_logic;
  signal n236 : std_logic;
  signal n237 : std_logic;
  signal n342 : std_logic_vector (5 downto 0);
  signal n345 : std_logic_vector (9 downto 0);
  signal n346 : std_logic_vector (15 downto 0);
  signal n377 : std_logic_vector (4 downto 0);
  signal n378 : std_logic;
  signal n379 : std_logic;
  signal n381 : std_logic_vector (9 downto 0);
  signal n393 : std_logic;
  signal n394 : std_logic;
  signal n395 : std_logic;
  signal n396 : std_logic;
  signal n399 : std_logic_vector (3 downto 0);
  signal n400 : std_logic;
  signal n401 : std_logic;
  signal n404 : std_logic_vector (3 downto 0);
  signal n405 : std_logic_vector (3 downto 0);
  signal n406 : std_logic;
  signal n407 : std_logic;
  signal n410 : std_logic_vector (3 downto 0);
  signal n411 : std_logic_vector (3 downto 0);
  signal n412 : std_logic_vector (3 downto 0);
  signal n517 : std_logic_vector (5 downto 0);
  signal n520 : std_logic_vector (9 downto 0);
  signal n521 : std_logic_vector (15 downto 0);
  signal n552 : std_logic_vector (4 downto 0);
  signal n553 : std_logic;
  signal n554 : std_logic;
  signal n556 : std_logic_vector (9 downto 0);
  signal n568 : std_logic;
  signal n569 : std_logic;
  signal n570 : std_logic;
  signal n571 : std_logic;
  signal n574 : std_logic_vector (3 downto 0);
  signal n575 : std_logic;
  signal n576 : std_logic;
  signal n579 : std_logic_vector (3 downto 0);
  signal n580 : std_logic_vector (3 downto 0);
  signal n581 : std_logic;
  signal n582 : std_logic;
  signal n585 : std_logic_vector (3 downto 0);
  signal n586 : std_logic_vector (3 downto 0);
  signal n587 : std_logic_vector (3 downto 0);
  signal n596 : std_logic_vector (9 downto 0);
  signal n610 : std_logic;
  signal n612 : std_logic;
  signal n613 : std_logic;
  signal n616 : std_logic;
  signal n618 : std_logic;
  signal n619 : std_logic;
  signal n622 : std_logic;
  signal n623 : std_logic;
  signal n624 : std_logic_vector (3 downto 0);
  signal n626 : std_logic;
  signal n628 : std_logic;
  signal n629 : std_logic;
  signal n631 : std_logic;
  signal n632 : std_logic;
  signal n634 : std_logic;
  signal n635 : std_logic;
  signal n637 : std_logic_vector (2 downto 0);
  signal n638 : std_logic;
  signal n642 : std_logic_vector (3 downto 0);
  signal n646 : std_logic;
  signal n649 : std_logic_vector (4 downto 0);
  signal n650 : std_logic_vector (10 downto 0);
  signal n659 : std_logic_vector (9 downto 0);
  signal n673 : std_logic;
  signal n675 : std_logic;
  signal n676 : std_logic;
  signal n679 : std_logic;
  signal n681 : std_logic;
  signal n682 : std_logic;
  signal n685 : std_logic;
  signal n686 : std_logic;
  signal n687 : std_logic_vector (3 downto 0);
  signal n689 : std_logic;
  signal n691 : std_logic;
  signal n692 : std_logic;
  signal n694 : std_logic;
  signal n695 : std_logic;
  signal n697 : std_logic;
  signal n698 : std_logic;
  signal n700 : std_logic_vector (2 downto 0);
  signal n701 : std_logic;
  signal n705 : std_logic_vector (3 downto 0);
  signal n709 : std_logic;
  signal n712 : std_logic_vector (4 downto 0);
  signal n713 : std_logic_vector (10 downto 0);
  signal n715 : std_logic;
  signal n717 : std_logic;
  signal n718 : std_logic;
  signal n721 : std_logic;
  signal n722 : std_logic;
  signal n724 : std_logic_vector (4 downto 0);
  signal n725 : std_logic;
  signal n726 : std_logic;
  signal n728 : std_logic_vector (4 downto 0);
  signal n729 : std_logic;
  signal n730 : std_logic;
  signal n732 : std_logic_vector (4 downto 0);
  signal n733 : std_logic;
  signal n734 : std_logic;
  signal n736 : std_logic_vector (4 downto 0);
  signal n737 : std_logic;
  signal n738 : std_logic;
  signal n740 : std_logic_vector (4 downto 0);
  signal n741 : std_logic;
  signal n742 : std_logic;
  signal n744 : std_logic_vector (4 downto 0);
  signal n745 : std_logic;
  signal n746 : std_logic;
  signal n748 : std_logic_vector (4 downto 0);
  signal n749 : std_logic;
  signal n750 : std_logic;
  signal n752 : std_logic_vector (4 downto 0);
  signal n753 : std_logic;
  signal n754 : std_logic;
  signal n756 : std_logic_vector (4 downto 0);
  signal n757 : std_logic;
  signal n758 : std_logic;
  signal n760 : std_logic_vector (4 downto 0);
  signal n761 : std_logic;
  signal n762 : std_logic;
  signal n764 : std_logic_vector (4 downto 0);
  signal n765 : std_logic_vector (31 downto 0);
  signal n767 : std_logic_vector (31 downto 0);
  signal n768 : std_logic_vector (30 downto 0);
  signal n769 : std_logic_vector (10 downto 0);
  signal n771 : std_logic;
  signal n773 : std_logic;
  signal n774 : std_logic;
  signal n777 : std_logic;
  signal n778 : std_logic;
  signal n780 : std_logic_vector (4 downto 0);
  signal n781 : std_logic;
  signal n782 : std_logic;
  signal n784 : std_logic_vector (4 downto 0);
  signal n785 : std_logic;
  signal n786 : std_logic;
  signal n788 : std_logic_vector (4 downto 0);
  signal n789 : std_logic;
  signal n790 : std_logic;
  signal n792 : std_logic_vector (4 downto 0);
  signal n793 : std_logic;
  signal n794 : std_logic;
  signal n796 : std_logic_vector (4 downto 0);
  signal n797 : std_logic;
  signal n798 : std_logic;
  signal n800 : std_logic_vector (4 downto 0);
  signal n801 : std_logic;
  signal n802 : std_logic;
  signal n804 : std_logic_vector (4 downto 0);
  signal n805 : std_logic;
  signal n806 : std_logic;
  signal n808 : std_logic_vector (4 downto 0);
  signal n809 : std_logic;
  signal n810 : std_logic;
  signal n812 : std_logic_vector (4 downto 0);
  signal n813 : std_logic;
  signal n814 : std_logic;
  signal n816 : std_logic_vector (4 downto 0);
  signal n817 : std_logic;
  signal n818 : std_logic;
  signal n820 : std_logic_vector (4 downto 0);
  signal n821 : std_logic_vector (31 downto 0);
  signal n823 : std_logic_vector (31 downto 0);
  signal n824 : std_logic_vector (30 downto 0);
  signal n825 : std_logic_vector (10 downto 0);
  signal n826 : std_logic_vector (10 downto 0);
  signal n828 : std_logic_vector (31 downto 0);
  signal n829 : std_logic_vector (10 downto 0);
  signal n830 : std_logic_vector (10 downto 0);
  signal n831 : std_logic_vector (31 downto 0);
  signal n832 : std_logic_vector (6 downto 0);
  signal n833 : std_logic_vector (6 downto 0);
  signal n834 : std_logic_vector (6 downto 0);
  signal n835 : std_logic_vector (6 downto 0);
  signal n836 : std_logic_vector (6 downto 0);
  signal n838 : std_logic_vector (6 downto 0);
  signal n839 : std_logic_vector (21 downto 0);
  signal n840 : std_logic_vector (21 downto 0);
  signal n841 : std_logic_vector (21 downto 0);
  signal n842 : std_logic_vector (13 downto 0);
  signal n864 : std_logic;
  signal n865 : std_logic;
  signal n867 : std_logic_vector (4 downto 0);
  signal n868 : std_logic;
  signal n869 : std_logic;
  signal n871 : std_logic_vector (4 downto 0);
  signal n872 : std_logic;
  signal n873 : std_logic;
  signal n875 : std_logic_vector (4 downto 0);
  signal n876 : std_logic;
  signal n877 : std_logic;
  signal n879 : std_logic_vector (4 downto 0);
  signal n880 : std_logic;
  signal n881 : std_logic;
  signal n883 : std_logic_vector (4 downto 0);
  signal n884 : std_logic;
  signal n885 : std_logic;
  signal n887 : std_logic_vector (4 downto 0);
  signal n888 : std_logic;
  signal n889 : std_logic;
  signal n891 : std_logic_vector (4 downto 0);
  signal n892 : std_logic;
  signal n893 : std_logic;
  signal n895 : std_logic_vector (4 downto 0);
  signal n896 : std_logic;
  signal n897 : std_logic;
  signal n899 : std_logic_vector (4 downto 0);
  signal n900 : std_logic;
  signal n901 : std_logic;
  signal n903 : std_logic_vector (4 downto 0);
  signal n904 : std_logic;
  signal n905 : std_logic;
  signal n907 : std_logic_vector (4 downto 0);
  signal n908 : std_logic;
  signal n909 : std_logic;
  signal n911 : std_logic_vector (4 downto 0);
  signal n912 : std_logic;
  signal n913 : std_logic;
  signal n915 : std_logic_vector (4 downto 0);
  signal n916 : std_logic;
  signal n917 : std_logic;
  signal n919 : std_logic_vector (4 downto 0);
  signal n920 : std_logic_vector (31 downto 0);
  signal n922 : std_logic_vector (31 downto 0);
  signal n924 : std_logic_vector (31 downto 0);
  signal n926 : std_logic_vector (6 downto 0);
  signal n927 : std_logic_vector (6 downto 0);
  signal n929 : std_logic;
  signal n930 : std_logic;
  signal n932 : std_logic;
  signal n934 : std_logic;
  signal n938 : std_logic;
  signal n940 : std_logic;
  signal n942 : std_logic;
  signal n945 : std_logic_vector (6 downto 0);
  signal n946 : std_logic_vector (31 downto 0);
  signal n947 : std_logic_vector (31 downto 0);
  signal n949 : std_logic_vector (6 downto 0);
  signal n950 : std_logic_vector (31 downto 0);
  signal n953 : std_logic;
  signal n956 : std_logic;
  signal n959 : std_logic;
  signal n960 : std_logic;
  signal n961 : std_logic;
  signal n963 : std_logic;
  signal n965 : std_logic;
  signal n966 : std_logic_vector (6 downto 0);
  signal n967 : std_logic_vector (31 downto 0);
  signal n969 : std_logic;
  signal n972 : std_logic;
  signal n976 : std_logic_vector (13 downto 0);
  signal n977 : std_logic_vector (31 downto 0);
  signal n978 : std_logic_vector (13 downto 0);
  signal n979 : std_logic;
  signal n980 : std_logic_vector (13 downto 0);
  signal n1096 : std_logic_vector (9 downto 0);
  signal n1101 : std_logic;
  signal n1103 : std_logic_vector (6 downto 0);
  signal n1105 : std_logic_vector (9 downto 0);
  signal n1107 : std_logic_vector (9 downto 0);
  signal n1108 : std_logic_vector (6 downto 0);
  signal n1109 : std_logic_vector (9 downto 0);
  signal n1110 : std_logic_vector (9 downto 0);
  signal n1111 : std_logic;
  signal n1113 : std_logic;
  signal n1114 : std_logic;
  signal n1115 : std_logic_vector (3 downto 0);
  signal n1116 : std_logic_vector (4 downto 0);
  signal n1126 : std_logic_vector (14 downto 0);
  signal n1128 : std_logic_vector (14 downto 0);
  signal n1131 : std_logic;
  signal n1148 : std_logic_vector (15 downto 0);
  signal n1150 : std_logic_vector (15 downto 0);
  signal n1158 : std_logic_vector (14 downto 0);
  signal n1159 : std_logic_vector (15 downto 0);
  signal n1162 : std_logic_vector (15 downto 0);
  signal n1163 : std_logic_vector (15 downto 0);
  signal n1190 : std_logic_vector (15 downto 0);
  signal n1218 : std_logic_vector (15 downto 0);
  signal n1246 : std_logic_vector (15 downto 0);
  signal n1285 : std_logic_vector (31 downto 0);
  signal n1286 : std_logic_vector (47 downto 0);
  signal n1289 : std_logic_vector (15 downto 0);
  signal n1301 : std_logic_vector (47 downto 0) := "000000000000000000000000000000000000000000000000";
begin
  wrap_clk <= clk;
  wrap_a <= typ_wrap_a(a);
  wrap_b <= typ_wrap_b(b);
  y <= std_logic_vector(wrap_y);
  wrap_y <= n1289;
  -- ../src/fmul16.vhd:30:10
  res <= n1246; -- (isignal)
  -- ../src/fmul16.vhd:31:10
  ffy <= n1301; -- (isignal)
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n73 <= wrap_a (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n74 <= '1' when n73 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n75 <= not n74;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n77 <= wrap_a (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n89 <= '1' when n77 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n90 <= not n89;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n91 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n92 <= not n91;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n95 <= "0101" when n92 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n96 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n97 <= not n96;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n100 <= "0100" when n97 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n101 <= n100 when n90 = '0' else n95;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n102 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n103 <= not n102;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n106 <= "0011" when n103 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n107 <= n106 when n75 = '0' else n101;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n108 <= n107 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n140 <= wrap_b (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n141 <= '1' when n140 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n142 <= not n141;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n144 <= wrap_b (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n156 <= '1' when n144 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n157 <= not n156;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n158 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n159 <= not n158;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n162 <= "0101" when n159 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n163 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n164 <= not n163;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n167 <= "0100" when n164 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n168 <= n167 when n157 = '0' else n162;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n169 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n170 <= not n169;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n173 <= "0011" when n170 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n174 <= n173 when n142 = '0' else n168;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n175 <= n174 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:905:17
  n178 <= '1' when n108 = "1010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:905:34
  n180 <= '1' when n175 = "1010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:905:23
  n181 <= n178 or n180;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:907:21
  n183 <= '1' when n108 = "0000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:907:38
  n185 <= '1' when n108 = "0001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:907:27
  n186 <= n183 or n185;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:908:21
  n188 <= '1' when n175 = "0000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:907:50
  n189 <= n186 or n188;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:908:38
  n191 <= '1' when n175 = "0001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:908:27
  n192 <= n189 or n191;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:912:22
  n195 <= '1' when n108 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:912:43
  n197 <= '1' when n108 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:912:32
  n198 <= n195 or n197;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:913:22
  n200 <= '1' when n175 = "0110" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:913:44
  n202 <= '1' when n175 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:913:33
  n203 <= n200 or n202;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:912:54
  n204 <= n203 and n198;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:914:22
  n206 <= '1' when n175 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:914:43
  n208 <= '1' when n175 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:914:32
  n209 <= n206 or n208;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:915:22
  n211 <= '1' when n108 = "0110" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:915:44
  n213 <= '1' when n108 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:915:33
  n214 <= n211 or n213;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:914:54
  n215 <= n214 and n209;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:913:57
  n216 <= n204 or n215;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:919:20
  n219 <= '1' when n108 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:919:41
  n221 <= '1' when n175 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:919:30
  n222 <= n219 or n221;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:920:23
  n224 <= '1' when n108 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:920:12
  n225 <= n222 or n224;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:920:44
  n227 <= '1' when n175 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:920:33
  n228 <= n225 or n227;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:924:19
  n230 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:924:33
  n231 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:924:28
  n232 <= n230 xor n231;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:888:14
  n234 <= n233 (14 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:927:19
  n235 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:927:33
  n236 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:927:28
  n237 <= n235 xor n236;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49
  n342 <= wrap_a (15 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15
  n345 <= wrap_a (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14
  n346 <= n342 & n345;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n377 <= n346 (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n378 <= '1' when n377 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n379 <= not n378;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n381 <= n346 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n393 <= '1' when n381 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n394 <= not n393;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n395 <= n346 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n396 <= not n395;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n399 <= "0101" when n396 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n400 <= n346 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n401 <= not n400;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n404 <= "0100" when n401 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n405 <= n404 when n394 = '0' else n399;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n406 <= n346 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n407 <= not n406;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n410 <= "0011" when n407 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n411 <= n410 when n379 = '0' else n405;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n412 <= n411 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49
  n517 <= wrap_b (15 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15
  n520 <= wrap_b (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14
  n521 <= n517 & n520;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n552 <= n521 (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n553 <= '1' when n552 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n554 <= not n553;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n556 <= n521 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n568 <= '1' when n556 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n569 <= not n568;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n570 <= n521 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n571 <= not n570;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n574 <= "0101" when n571 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n575 <= n521 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n576 <= not n575;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n579 <= "0100" when n576 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n580 <= n579 when n569 = '0' else n574;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n581 <= n521 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n582 <= not n581;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n585 <= "0011" when n582 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n586 <= n585 when n554 = '0' else n580;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n587 <= n586 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27
  n596 <= n346 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7
  n610 <= '1' when n412 = "0110" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n612 <= '1' when n412 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n613 <= n610 or n612;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7
  n616 <= '1' when n412 = "0111" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n618 <= '1' when n412 = "0100" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n619 <= n616 or n618;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42
  n622 <= n346 (14);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35
  n623 <= not n622;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n624 <= n346 (13 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7
  n626 <= '1' when n412 = "1000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n628 <= '1' when n412 = "0011" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n629 <= n626 or n628;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n631 <= '1' when n412 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n632 <= n629 or n631;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n634 <= '1' when n412 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n635 <= n632 or n634;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  n637 <= n635 & n619 & n613;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n637 select n638 <=
    '1' when "100",
    '0' when "010",
    '0' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n637 select n642 <=
    n624 when "100",
    "0001" when "010",
    "0001" when "001",
    "1111" when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n637 select n646 <=
    n623 when "100",
    '1' when "010",
    '1' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n649 <= n646 & n642;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5
  n650 <= n638 & n596;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27
  n659 <= n521 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7
  n673 <= '1' when n587 = "0110" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n675 <= '1' when n587 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n676 <= n673 or n675;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7
  n679 <= '1' when n587 = "0111" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n681 <= '1' when n587 = "0100" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n682 <= n679 or n681;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42
  n685 <= n521 (14);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35
  n686 <= not n685;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n687 <= n521 (13 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7
  n689 <= '1' when n587 = "1000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n691 <= '1' when n587 = "0011" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n692 <= n689 or n691;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n694 <= '1' when n587 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n695 <= n692 or n694;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n697 <= '1' when n587 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n698 <= n695 or n697;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  n700 <= n698 & n682 & n676;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n700 select n701 <=
    '1' when "100",
    '0' when "010",
    '0' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n700 select n705 <=
    n687 when "100",
    "0001" when "010",
    "0001" when "001",
    "1111" when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n700 select n709 <=
    n686 when "100",
    '1' when "010",
    '1' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n712 <= n709 & n705;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5
  n713 <= n701 & n659;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:952:19
  n715 <= '1' when n587 = "0111" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:952:45
  n717 <= '1' when n587 = "0100" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:952:34
  n718 <= n715 or n717;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n721 <= n713 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n722 <= '1' when n721 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n724 <= "11111" when n722 = '0' else "00000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n725 <= n713 (1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n726 <= '1' when n725 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n728 <= n724 when n726 = '0' else "00001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n729 <= n713 (2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n730 <= '1' when n729 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n732 <= n728 when n730 = '0' else "00010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n733 <= n713 (3);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n734 <= '1' when n733 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n736 <= n732 when n734 = '0' else "00011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n737 <= n713 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n738 <= '1' when n737 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n740 <= n736 when n738 = '0' else "00100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n741 <= n713 (5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n742 <= '1' when n741 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n744 <= n740 when n742 = '0' else "00101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n745 <= n713 (6);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n746 <= '1' when n745 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n748 <= n744 when n746 = '0' else "00110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n749 <= n713 (7);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n750 <= '1' when n749 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n752 <= n748 when n750 = '0' else "00111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n753 <= n713 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n754 <= '1' when n753 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n756 <= n752 when n754 = '0' else "01000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n757 <= n713 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n758 <= '1' when n757 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n760 <= n756 when n758 = '0' else "01001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n761 <= n713 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n762 <= '1' when n761 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n764 <= n760 when n762 = '0' else "01010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36
  n765 <= std_logic_vector (resize (signed (n764), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:953:34
  n767 <= std_logic_vector (unsigned'("00000000000000000000000000001010") - unsigned (n765));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:954:39
  n768 <= n767 (30 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:954:19
  n769 <= std_logic_vector (shift_left (unsigned (n713), to_integer (unsigned (n768))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:955:22
  n771 <= '1' when n412 = "0111" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:955:48
  n773 <= '1' when n412 = "0100" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:955:37
  n774 <= n771 or n773;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n777 <= n650 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n778 <= '1' when n777 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n780 <= "11111" when n778 = '0' else "00000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n781 <= n650 (1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n782 <= '1' when n781 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n784 <= n780 when n782 = '0' else "00001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n785 <= n650 (2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n786 <= '1' when n785 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n788 <= n784 when n786 = '0' else "00010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n789 <= n650 (3);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n790 <= '1' when n789 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n792 <= n788 when n790 = '0' else "00011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n793 <= n650 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n794 <= '1' when n793 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n796 <= n792 when n794 = '0' else "00100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n797 <= n650 (5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n798 <= '1' when n797 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n800 <= n796 when n798 = '0' else "00101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n801 <= n650 (6);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n802 <= '1' when n801 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n804 <= n800 when n802 = '0' else "00110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n805 <= n650 (7);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n806 <= '1' when n805 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n808 <= n804 when n806 = '0' else "00111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n809 <= n650 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n810 <= '1' when n809 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n812 <= n808 when n810 = '0' else "01000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n813 <= n650 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n814 <= '1' when n813 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n816 <= n812 when n814 = '0' else "01001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n817 <= n650 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n818 <= '1' when n817 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n820 <= n816 when n818 = '0' else "01010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36
  n821 <= std_logic_vector (resize (signed (n820), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:956:34
  n823 <= std_logic_vector (unsigned'("00000000000000000000000000001010") - unsigned (n821));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:957:39
  n824 <= n823 (30 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:957:19
  n825 <= std_logic_vector (shift_left (unsigned (n650), to_integer (unsigned (n824))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7
  n826 <= n650 when n774 = '0' else n825;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7
  n828 <= "00000000000000000000000000000000" when n774 = '0' else n823;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7
  n829 <= n826 when n718 = '0' else n650;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7
  n830 <= n713 when n718 = '0' else n769;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7
  n831 <= n828 when n718 = '0' else n767;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:964:17
  n832 <= std_logic_vector (resize (signed (n649), 7));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48
  n833 <= std_logic_vector (resize (signed (n712), 7));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48
  n834 <= std_logic_vector (unsigned (n832) + unsigned (n833));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57
  n835 <= n831 (6 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57
  n836 <= std_logic_vector (unsigned (n834) - unsigned (n835));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:964:66
  n838 <= std_logic_vector (unsigned (n836) + unsigned'("0000001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24
  n839 <= "00000000000" & n829;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24
  n840 <= "00000000000" & n830;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24
  n841 <= std_logic_vector (resize (unsigned (n839) * unsigned (n840), 22));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:966:24
  n842 <= n841 (21 downto 8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n864 <= n841 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n865 <= '1' when n864 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n867 <= "11111" when n865 = '0' else "00000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n868 <= n841 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n869 <= '1' when n868 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n871 <= n867 when n869 = '0' else "00001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n872 <= n841 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n873 <= '1' when n872 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n875 <= n871 when n873 = '0' else "00010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n876 <= n841 (11);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n877 <= '1' when n876 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n879 <= n875 when n877 = '0' else "00011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n880 <= n841 (12);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n881 <= '1' when n880 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n883 <= n879 when n881 = '0' else "00100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n884 <= n841 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n885 <= '1' when n884 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n887 <= n883 when n885 = '0' else "00101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n888 <= n841 (14);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n889 <= '1' when n888 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n891 <= n887 when n889 = '0' else "00110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n892 <= n841 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n893 <= '1' when n892 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n895 <= n891 when n893 = '0' else "00111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n896 <= n841 (16);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n897 <= '1' when n896 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n899 <= n895 when n897 = '0' else "01000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n900 <= n841 (17);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n901 <= '1' when n900 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n903 <= n899 when n901 = '0' else "01001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n904 <= n841 (18);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n905 <= '1' when n904 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n907 <= n903 when n905 = '0' else "01010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n908 <= n841 (19);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n909 <= '1' when n908 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n911 <= n907 when n909 = '0' else "01011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n912 <= n841 (20);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n913 <= '1' when n912 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n915 <= n911 when n913 = '0' else "01100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n916 <= n841 (21);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n917 <= '1' when n916 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n919 <= n915 when n917 = '0' else "01101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n920 <= std_logic_vector (resize (signed (n919), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16
  n922 <= std_logic_vector (unsigned (n920) - unsigned'("00000000000000000000000000001010"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33
  n924 <= std_logic_vector (unsigned (n922) - unsigned'("00000000000000000000000000000010"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39
  n926 <= n924 (6 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39
  n927 <= std_logic_vector (unsigned (n838) + unsigned (n926));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9
  n929 <= '1' when n842 /= (13 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20
  n930 <= not n929;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17
  n932 <= '1' when signed (n927) <= signed'("1110000") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55
  n934 <= '1' and n932;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7
  n938 <= n934 or '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15
  n940 <= '1' when signed (n927) >= signed'("1100110") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9
  n942 <= '1' and n940;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38
  n945 <= std_logic_vector (unsigned (n838) + unsigned'("0001111"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20
  n946 <= std_logic_vector (resize (signed (n945), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19
  n947 <= std_logic_vector(-signed (n946));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n949 <= n927 when n960 = '0' else "1110000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n950 <= n924 when n961 = '0' else n947;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7
  n953 <= '1' when n942 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16
  n956 <= '1' when signed (n927) > signed'("0001110") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5
  n959 <= '0' when n956 = '0' else '1';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n960 <= n942 and n938;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n961 <= n942 and n938;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n963 <= '0' when n938 = '0' else n953;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n965 <= n959 when n938 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n966 <= n949 when n930 = '0' else n927;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n967 <= n950 when n930 = '0' else n924;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n969 <= n963 when n930 = '0' else '1';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n972 <= n965 when n930 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n976 <= std_logic_vector (shift_right (unsigned (n842), to_integer(unsigned (n967))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n977 <= std_logic_vector(-signed (n967));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n978 <= std_logic_vector (shift_left (unsigned (n842), to_integer (unsigned (n977))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n979 <= n967 (31);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n980 <= n976 when n979 = '0' else n978;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38
  n1096 <= n980 (11 downto 2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8
  n1101 <= '1' when n1096 = (9 downto 0 => '1') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29
  n1103 <= std_logic_vector (unsigned (n966) + unsigned'("0000001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29
  n1105 <= std_logic_vector (unsigned (n1096) + unsigned'("0000000001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5
  n1107 <= n1105 when n1101 = '0' else "0000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7
  n1108 <= n966 when n1111 = '0' else n1103;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26
  n1109 <= n980 (11 downto 2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7
  n1110 <= n1109 when std_logic'('0') = '0' else n1107;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7
  n1111 <= n1101 and '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55
  n1113 <= n1108 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45
  n1114 <= not n1113;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14
  n1115 <= n1108 (3 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14
  n1116 <= n1114 & n1115;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5
  n1126 <= n1116 & n1110;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5
  n1128 <= n1126 when n972 = '0' else "111110000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5
  n1131 <= 'X' when n972 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5
  n1148 <= n1131 & n1128;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5
  n1150 <= n1148 when n969 = '0' else "0000000000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14
  n1158 <= n1150 (14 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14
  n1159 <= n237 & n1158;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5
  n1162 <= n232 & n234;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5
  n1163 <= n1159 when n228 = '0' else n1162;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:912:5
  n1190 <= n1163 when n216 = '0' else "0111110000000001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:907:5
  n1218 <= n1190 when n192 = '0' else "0111110000000001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:905:5
  n1246 <= n1218 when n181 = '0' else (15 downto 0 => 'X');
  -- ../src/fmul16.vhd:35:13
  n1285 <= ffy (31 downto 0);
  -- ../src/fmul16.vhd:35:37
  n1286 <= n1285 & res;
  -- ../src/fmul16.vhd:36:20
  n1289 <= ffy (47 downto 32);
  -- ../src/fmul16.vhd:35:3
  process (wrap_clk)
  begin
    if rising_edge (wrap_clk) then
      n1301 <= n1286;
    end if;
  end process;
end rtl;
