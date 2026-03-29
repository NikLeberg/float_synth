library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity fadd16_base is
  generic (
    N_STAGES: positive := 7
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

architecture rtl of fadd16_base is
  signal wrap_clk: std_logic;
  subtype typ_wrap_a is std_logic_vector (15 downto 0);
  signal wrap_a: typ_wrap_a;
  subtype typ_wrap_b is std_logic_vector (15 downto 0);
  signal wrap_b: typ_wrap_b;
  subtype typ_wrap_y is std_logic_vector (15 downto 0);
  signal wrap_y: typ_wrap_y;
  signal res : std_logic_vector (15 downto 0);
  signal ffy : std_logic_vector (111 downto 0);
  signal n77 : std_logic_vector (4 downto 0);
  signal n78 : std_logic;
  signal n79 : std_logic;
  signal n81 : std_logic_vector (9 downto 0);
  signal n93 : std_logic;
  signal n94 : std_logic;
  signal n95 : std_logic;
  signal n96 : std_logic;
  signal n99 : std_logic_vector (3 downto 0);
  signal n100 : std_logic;
  signal n101 : std_logic;
  signal n104 : std_logic_vector (3 downto 0);
  signal n105 : std_logic_vector (3 downto 0);
  signal n106 : std_logic;
  signal n107 : std_logic;
  signal n110 : std_logic_vector (3 downto 0);
  signal n111 : std_logic_vector (3 downto 0);
  signal n112 : std_logic_vector (3 downto 0);
  signal n144 : std_logic_vector (4 downto 0);
  signal n145 : std_logic;
  signal n146 : std_logic;
  signal n148 : std_logic_vector (9 downto 0);
  signal n160 : std_logic;
  signal n161 : std_logic;
  signal n162 : std_logic;
  signal n163 : std_logic;
  signal n166 : std_logic_vector (3 downto 0);
  signal n167 : std_logic;
  signal n168 : std_logic;
  signal n171 : std_logic_vector (3 downto 0);
  signal n172 : std_logic_vector (3 downto 0);
  signal n173 : std_logic;
  signal n174 : std_logic;
  signal n177 : std_logic_vector (3 downto 0);
  signal n178 : std_logic_vector (3 downto 0);
  signal n179 : std_logic_vector (3 downto 0);
  signal n182 : std_logic;
  signal n184 : std_logic;
  signal n185 : std_logic;
  signal n187 : std_logic;
  signal n189 : std_logic;
  signal n190 : std_logic;
  signal n192 : std_logic;
  signal n193 : std_logic;
  signal n195 : std_logic;
  signal n196 : std_logic;
  signal n198 : std_logic;
  signal n200 : std_logic;
  signal n201 : std_logic;
  signal n202 : std_logic;
  signal n204 : std_logic;
  signal n206 : std_logic;
  signal n207 : std_logic;
  signal n208 : std_logic;
  signal n211 : std_logic;
  signal n213 : std_logic;
  signal n214 : std_logic;
  signal n217 : std_logic;
  signal n219 : std_logic;
  signal n220 : std_logic;
  signal n223 : std_logic;
  signal n225 : std_logic;
  signal n226 : std_logic;
  signal n332 : std_logic_vector (5 downto 0);
  signal n335 : std_logic_vector (9 downto 0);
  signal n336 : std_logic_vector (15 downto 0);
  signal n367 : std_logic_vector (4 downto 0);
  signal n368 : std_logic;
  signal n369 : std_logic;
  signal n371 : std_logic_vector (9 downto 0);
  signal n383 : std_logic;
  signal n384 : std_logic;
  signal n385 : std_logic;
  signal n386 : std_logic;
  signal n389 : std_logic_vector (3 downto 0);
  signal n390 : std_logic;
  signal n391 : std_logic;
  signal n394 : std_logic_vector (3 downto 0);
  signal n395 : std_logic_vector (3 downto 0);
  signal n396 : std_logic;
  signal n397 : std_logic;
  signal n400 : std_logic_vector (3 downto 0);
  signal n401 : std_logic_vector (3 downto 0);
  signal n402 : std_logic_vector (3 downto 0);
  signal n507 : std_logic_vector (5 downto 0);
  signal n510 : std_logic_vector (9 downto 0);
  signal n511 : std_logic_vector (15 downto 0);
  signal n542 : std_logic_vector (4 downto 0);
  signal n543 : std_logic;
  signal n544 : std_logic;
  signal n546 : std_logic_vector (9 downto 0);
  signal n558 : std_logic;
  signal n559 : std_logic;
  signal n560 : std_logic;
  signal n561 : std_logic;
  signal n564 : std_logic_vector (3 downto 0);
  signal n565 : std_logic;
  signal n566 : std_logic;
  signal n569 : std_logic_vector (3 downto 0);
  signal n570 : std_logic_vector (3 downto 0);
  signal n571 : std_logic;
  signal n572 : std_logic;
  signal n575 : std_logic_vector (3 downto 0);
  signal n576 : std_logic_vector (3 downto 0);
  signal n577 : std_logic_vector (3 downto 0);
  signal n586 : std_logic_vector (9 downto 0);
  signal n600 : std_logic;
  signal n602 : std_logic;
  signal n603 : std_logic;
  signal n606 : std_logic;
  signal n608 : std_logic;
  signal n609 : std_logic;
  signal n612 : std_logic;
  signal n613 : std_logic;
  signal n614 : std_logic_vector (3 downto 0);
  signal n616 : std_logic;
  signal n618 : std_logic;
  signal n619 : std_logic;
  signal n621 : std_logic;
  signal n622 : std_logic;
  signal n624 : std_logic;
  signal n625 : std_logic;
  signal n627 : std_logic_vector (2 downto 0);
  signal n628 : std_logic;
  signal n632 : std_logic_vector (3 downto 0);
  signal n636 : std_logic;
  signal n639 : std_logic_vector (4 downto 0);
  signal n640 : std_logic_vector (10 downto 0);
  constant n641 : std_logic_vector (13 downto 0) := "00000000000000";
  signal n642 : std_logic;
  signal n643 : std_logic_vector (1 downto 0);
  signal n652 : std_logic_vector (9 downto 0);
  signal n666 : std_logic;
  signal n668 : std_logic;
  signal n669 : std_logic;
  signal n672 : std_logic;
  signal n674 : std_logic;
  signal n675 : std_logic;
  signal n678 : std_logic;
  signal n679 : std_logic;
  signal n680 : std_logic_vector (3 downto 0);
  signal n682 : std_logic;
  signal n684 : std_logic;
  signal n685 : std_logic;
  signal n687 : std_logic;
  signal n688 : std_logic;
  signal n690 : std_logic;
  signal n691 : std_logic;
  signal n693 : std_logic_vector (2 downto 0);
  signal n694 : std_logic;
  signal n698 : std_logic_vector (3 downto 0);
  signal n702 : std_logic;
  signal n705 : std_logic_vector (4 downto 0);
  signal n706 : std_logic_vector (10 downto 0);
  constant n707 : std_logic_vector (13 downto 0) := "00000000000000";
  signal n708 : std_logic;
  signal n709 : std_logic_vector (1 downto 0);
  signal n710 : std_logic;
  signal n711 : std_logic_vector (5 downto 0);
  signal n712 : std_logic_vector (5 downto 0);
  signal n713 : std_logic_vector (5 downto 0);
  signal n715 : std_logic;
  signal n716 : std_logic;
  signal n717 : std_logic_vector (5 downto 0);
  signal n718 : std_logic_vector (13 downto 0);
  signal n719 : std_logic_vector (13 downto 0);
  signal n720 : std_logic;
  signal n722 : std_logic;
  signal n723 : std_logic_vector (5 downto 0);
  signal n725 : std_logic_vector (30 downto 0);
  signal n726 : std_logic_vector (13 downto 0);
  signal n727 : std_logic_vector (13 downto 0);
  signal n728 : std_logic_vector (13 downto 0);
  signal n729 : std_logic;
  signal n730 : std_logic_vector (5 downto 0);
  signal n733 : std_logic_vector (30 downto 0);
  signal n739 : std_logic_vector (3 downto 0);
  signal n741 : std_logic_vector (13 downto 0);
  signal n744 : std_logic_vector (31 downto 0);
  signal n746 : std_logic;
  signal n747 : std_logic_vector (13 downto 0);
  signal n748 : std_logic;
  signal n749 : std_logic;
  signal n750 : std_logic;
  signal n751 : std_logic_vector (31 downto 0);
  signal n753 : std_logic;
  signal n754 : std_logic_vector (13 downto 0);
  signal n755 : std_logic;
  signal n756 : std_logic;
  signal n757 : std_logic;
  signal n758 : std_logic_vector (31 downto 0);
  signal n760 : std_logic;
  signal n761 : std_logic_vector (13 downto 0);
  signal n762 : std_logic;
  signal n763 : std_logic;
  signal n764 : std_logic;
  signal n765 : std_logic_vector (31 downto 0);
  signal n767 : std_logic;
  signal n768 : std_logic_vector (13 downto 0);
  signal n769 : std_logic;
  signal n770 : std_logic;
  signal n771 : std_logic;
  signal n772 : std_logic_vector (31 downto 0);
  signal n774 : std_logic;
  signal n775 : std_logic_vector (13 downto 0);
  signal n776 : std_logic;
  signal n777 : std_logic;
  signal n778 : std_logic;
  signal n779 : std_logic_vector (31 downto 0);
  signal n781 : std_logic;
  signal n782 : std_logic_vector (13 downto 0);
  signal n783 : std_logic;
  signal n784 : std_logic;
  signal n785 : std_logic;
  signal n786 : std_logic_vector (31 downto 0);
  signal n788 : std_logic;
  signal n789 : std_logic_vector (13 downto 0);
  signal n790 : std_logic;
  signal n791 : std_logic;
  signal n792 : std_logic;
  signal n793 : std_logic_vector (31 downto 0);
  signal n795 : std_logic;
  signal n796 : std_logic_vector (13 downto 0);
  signal n797 : std_logic;
  signal n798 : std_logic;
  signal n799 : std_logic;
  signal n800 : std_logic_vector (31 downto 0);
  signal n802 : std_logic;
  signal n803 : std_logic_vector (13 downto 0);
  signal n804 : std_logic;
  signal n805 : std_logic;
  signal n806 : std_logic;
  signal n807 : std_logic_vector (31 downto 0);
  signal n809 : std_logic;
  signal n810 : std_logic_vector (13 downto 0);
  signal n811 : std_logic;
  signal n812 : std_logic;
  signal n813 : std_logic;
  signal n814 : std_logic_vector (31 downto 0);
  signal n816 : std_logic;
  signal n817 : std_logic_vector (13 downto 0);
  signal n818 : std_logic;
  signal n819 : std_logic;
  signal n820 : std_logic;
  signal n821 : std_logic_vector (31 downto 0);
  signal n823 : std_logic;
  signal n824 : std_logic_vector (13 downto 0);
  signal n825 : std_logic;
  signal n826 : std_logic;
  signal n827 : std_logic;
  signal n828 : std_logic_vector (31 downto 0);
  signal n830 : std_logic;
  signal n831 : std_logic_vector (13 downto 0);
  signal n832 : std_logic;
  signal n833 : std_logic;
  signal n834 : std_logic;
  signal n835 : std_logic_vector (31 downto 0);
  signal n837 : std_logic;
  signal n838 : std_logic_vector (13 downto 0);
  signal n839 : std_logic;
  signal n840 : std_logic;
  signal n841 : std_logic;
  signal n843 : std_logic;
  signal n844 : std_logic;
  signal n845 : std_logic_vector (5 downto 0);
  signal n846 : std_logic_vector (13 downto 0);
  signal n847 : std_logic_vector (13 downto 0);
  signal n848 : std_logic;
  signal n849 : std_logic_vector (13 downto 0);
  signal n850 : std_logic_vector (13 downto 0);
  signal n851 : std_logic_vector (13 downto 0);
  signal n852 : std_logic_vector (13 downto 0);
  signal n853 : std_logic_vector (13 downto 0);
  signal n854 : std_logic_vector (13 downto 0);
  signal n857 : std_logic;
  signal n859 : std_logic;
  signal n860 : std_logic;
  signal n861 : std_logic_vector (5 downto 0);
  signal n862 : std_logic_vector (13 downto 0);
  signal n863 : std_logic_vector (13 downto 0);
  signal n864 : std_logic;
  signal n866 : std_logic;
  signal n868 : std_logic_vector (30 downto 0);
  signal n869 : std_logic_vector (13 downto 0);
  signal n870 : std_logic_vector (13 downto 0);
  signal n871 : std_logic_vector (13 downto 0);
  signal n872 : std_logic;
  signal n873 : std_logic_vector (5 downto 0);
  signal n876 : std_logic_vector (30 downto 0);
  signal n882 : std_logic_vector (3 downto 0);
  signal n884 : std_logic_vector (13 downto 0);
  signal n887 : std_logic_vector (31 downto 0);
  signal n889 : std_logic;
  signal n890 : std_logic_vector (13 downto 0);
  signal n891 : std_logic;
  signal n892 : std_logic;
  signal n893 : std_logic;
  signal n894 : std_logic_vector (31 downto 0);
  signal n896 : std_logic;
  signal n897 : std_logic_vector (13 downto 0);
  signal n898 : std_logic;
  signal n899 : std_logic;
  signal n900 : std_logic;
  signal n901 : std_logic_vector (31 downto 0);
  signal n903 : std_logic;
  signal n904 : std_logic_vector (13 downto 0);
  signal n905 : std_logic;
  signal n906 : std_logic;
  signal n907 : std_logic;
  signal n908 : std_logic_vector (31 downto 0);
  signal n910 : std_logic;
  signal n911 : std_logic_vector (13 downto 0);
  signal n912 : std_logic;
  signal n913 : std_logic;
  signal n914 : std_logic;
  signal n915 : std_logic_vector (31 downto 0);
  signal n917 : std_logic;
  signal n918 : std_logic_vector (13 downto 0);
  signal n919 : std_logic;
  signal n920 : std_logic;
  signal n921 : std_logic;
  signal n922 : std_logic_vector (31 downto 0);
  signal n924 : std_logic;
  signal n925 : std_logic_vector (13 downto 0);
  signal n926 : std_logic;
  signal n927 : std_logic;
  signal n928 : std_logic;
  signal n929 : std_logic_vector (31 downto 0);
  signal n931 : std_logic;
  signal n932 : std_logic_vector (13 downto 0);
  signal n933 : std_logic;
  signal n934 : std_logic;
  signal n935 : std_logic;
  signal n936 : std_logic_vector (31 downto 0);
  signal n938 : std_logic;
  signal n939 : std_logic_vector (13 downto 0);
  signal n940 : std_logic;
  signal n941 : std_logic;
  signal n942 : std_logic;
  signal n943 : std_logic_vector (31 downto 0);
  signal n945 : std_logic;
  signal n946 : std_logic_vector (13 downto 0);
  signal n947 : std_logic;
  signal n948 : std_logic;
  signal n949 : std_logic;
  signal n950 : std_logic_vector (31 downto 0);
  signal n952 : std_logic;
  signal n953 : std_logic_vector (13 downto 0);
  signal n954 : std_logic;
  signal n955 : std_logic;
  signal n956 : std_logic;
  signal n957 : std_logic_vector (31 downto 0);
  signal n959 : std_logic;
  signal n960 : std_logic_vector (13 downto 0);
  signal n961 : std_logic;
  signal n962 : std_logic;
  signal n963 : std_logic;
  signal n964 : std_logic_vector (31 downto 0);
  signal n966 : std_logic;
  signal n967 : std_logic_vector (13 downto 0);
  signal n968 : std_logic;
  signal n969 : std_logic;
  signal n970 : std_logic;
  signal n971 : std_logic_vector (31 downto 0);
  signal n973 : std_logic;
  signal n974 : std_logic_vector (13 downto 0);
  signal n975 : std_logic;
  signal n976 : std_logic;
  signal n977 : std_logic;
  signal n978 : std_logic_vector (31 downto 0);
  signal n980 : std_logic;
  signal n981 : std_logic_vector (13 downto 0);
  signal n982 : std_logic;
  signal n983 : std_logic;
  signal n984 : std_logic;
  signal n986 : std_logic_vector (13 downto 0);
  signal n988 : std_logic_vector (13 downto 0);
  signal n990 : std_logic_vector (5 downto 0);
  signal n993 : std_logic;
  signal n995 : std_logic;
  signal n996 : std_logic_vector (13 downto 0);
  signal n998 : std_logic_vector (13 downto 0);
  signal n999 : std_logic_vector (5 downto 0);
  signal n1001 : std_logic;
  signal n1002 : std_logic;
  signal n1003 : std_logic_vector (13 downto 0);
  signal n1004 : std_logic_vector (13 downto 0);
  signal n1005 : std_logic_vector (5 downto 0);
  signal n1006 : std_logic;
  signal n1008 : std_logic;
  signal n1009 : std_logic_vector (13 downto 0);
  signal n1010 : std_logic_vector (13 downto 0);
  signal n1011 : std_logic_vector (5 downto 0);
  signal n1014 : std_logic;
  signal n1015 : std_logic;
  signal n1016 : std_logic_vector (13 downto 0);
  signal n1018 : std_logic_vector (13 downto 0);
  signal n1019 : std_logic_vector (5 downto 0);
  signal n1022 : std_logic;
  signal n1023 : std_logic;
  signal n1024 : std_logic;
  signal n1025 : std_logic;
  signal n1026 : std_logic_vector (12 downto 0);
  signal n1027 : std_logic;
  signal n1028 : std_logic;
  signal n1029 : std_logic;
  signal n1030 : std_logic_vector (13 downto 0);
  signal n1031 : std_logic_vector (13 downto 0);
  signal n1032 : std_logic;
  signal n1033 : std_logic_vector (13 downto 0);
  signal n1034 : std_logic_vector (13 downto 0);
  signal n1035 : std_logic;
  signal n1036 : std_logic;
  signal n1037 : std_logic;
  signal n1038 : std_logic_vector (13 downto 0);
  signal n1039 : std_logic;
  signal n1040 : std_logic;
  signal n1041 : std_logic;
  signal n1043 : std_logic;
  signal n1063 : std_logic;
  signal n1064 : std_logic;
  signal n1066 : std_logic_vector (4 downto 0);
  signal n1067 : std_logic;
  signal n1068 : std_logic;
  signal n1070 : std_logic_vector (4 downto 0);
  signal n1071 : std_logic;
  signal n1072 : std_logic;
  signal n1074 : std_logic_vector (4 downto 0);
  signal n1075 : std_logic;
  signal n1076 : std_logic;
  signal n1078 : std_logic_vector (4 downto 0);
  signal n1079 : std_logic;
  signal n1080 : std_logic;
  signal n1082 : std_logic_vector (4 downto 0);
  signal n1083 : std_logic;
  signal n1084 : std_logic;
  signal n1086 : std_logic_vector (4 downto 0);
  signal n1087 : std_logic;
  signal n1088 : std_logic;
  signal n1090 : std_logic_vector (4 downto 0);
  signal n1091 : std_logic;
  signal n1092 : std_logic;
  signal n1094 : std_logic_vector (4 downto 0);
  signal n1095 : std_logic;
  signal n1096 : std_logic;
  signal n1098 : std_logic_vector (4 downto 0);
  signal n1099 : std_logic;
  signal n1100 : std_logic;
  signal n1102 : std_logic_vector (4 downto 0);
  signal n1103 : std_logic;
  signal n1104 : std_logic;
  signal n1106 : std_logic_vector (4 downto 0);
  signal n1107 : std_logic;
  signal n1108 : std_logic;
  signal n1110 : std_logic_vector (4 downto 0);
  signal n1111 : std_logic;
  signal n1112 : std_logic;
  signal n1114 : std_logic_vector (4 downto 0);
  signal n1115 : std_logic;
  signal n1116 : std_logic;
  signal n1118 : std_logic_vector (4 downto 0);
  signal n1119 : std_logic_vector (31 downto 0);
  signal n1121 : std_logic_vector (31 downto 0);
  signal n1123 : std_logic_vector (31 downto 0);
  signal n1125 : std_logic_vector (6 downto 0);
  signal n1126 : std_logic_vector (6 downto 0);
  signal n1127 : std_logic_vector (6 downto 0);
  signal n1129 : std_logic;
  signal n1130 : std_logic;
  signal n1132 : std_logic;
  signal n1134 : std_logic;
  signal n1138 : std_logic;
  signal n1140 : std_logic;
  signal n1142 : std_logic;
  signal n1145 : std_logic_vector (5 downto 0);
  signal n1146 : std_logic_vector (31 downto 0);
  signal n1147 : std_logic_vector (31 downto 0);
  signal n1149 : std_logic_vector (6 downto 0);
  signal n1150 : std_logic_vector (31 downto 0);
  signal n1153 : std_logic;
  signal n1156 : std_logic;
  signal n1159 : std_logic;
  signal n1160 : std_logic;
  signal n1161 : std_logic;
  signal n1163 : std_logic;
  signal n1165 : std_logic;
  signal n1166 : std_logic_vector (6 downto 0);
  signal n1167 : std_logic_vector (31 downto 0);
  signal n1169 : std_logic;
  signal n1172 : std_logic;
  signal n1176 : std_logic_vector (13 downto 0);
  signal n1177 : std_logic_vector (31 downto 0);
  signal n1178 : std_logic_vector (13 downto 0);
  signal n1179 : std_logic;
  signal n1180 : std_logic_vector (13 downto 0);
  signal n1296 : std_logic_vector (9 downto 0);
  signal n1301 : std_logic;
  signal n1303 : std_logic_vector (6 downto 0);
  signal n1305 : std_logic_vector (9 downto 0);
  signal n1307 : std_logic_vector (9 downto 0);
  signal n1308 : std_logic_vector (6 downto 0);
  signal n1309 : std_logic_vector (9 downto 0);
  signal n1310 : std_logic_vector (9 downto 0);
  signal n1311 : std_logic;
  signal n1313 : std_logic;
  signal n1314 : std_logic;
  signal n1315 : std_logic_vector (3 downto 0);
  signal n1316 : std_logic_vector (4 downto 0);
  signal n1326 : std_logic_vector (14 downto 0);
  signal n1328 : std_logic_vector (14 downto 0);
  signal n1331 : std_logic;
  signal n1348 : std_logic_vector (15 downto 0);
  signal n1350 : std_logic_vector (15 downto 0);
  signal n1358 : std_logic_vector (14 downto 0);
  signal n1359 : std_logic_vector (15 downto 0);
  signal n1363 : std_logic_vector (15 downto 0);
  signal n1402 : std_logic_vector (15 downto 0);
  signal n1438 : std_logic_vector (15 downto 0);
  signal n1474 : std_logic_vector (15 downto 0);
  signal n1510 : std_logic_vector (15 downto 0);
  signal n1561 : std_logic_vector (95 downto 0);
  signal n1562 : std_logic_vector (111 downto 0);
  signal n1565 : std_logic_vector (15 downto 0);
  signal n1577 : std_logic_vector (111 downto 0) := "0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
  signal n1579 : std_logic_vector (15 downto 0);
  signal n1580 : std_logic;
  signal n1582 : std_logic_vector (15 downto 0);
  signal n1583 : std_logic;
begin
  wrap_clk <= clk;
  wrap_a <= typ_wrap_a(a);
  wrap_b <= typ_wrap_b(b);
  y <= std_logic_vector(wrap_y);
  wrap_y <= n1565;
  -- ../src/fadd16.vhd:30:10
  res <= n1510; -- (isignal)
  -- ../src/fadd16.vhd:31:10
  ffy <= n1577; -- (isignal)
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n77 <= wrap_a (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n78 <= '1' when n77 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n79 <= not n78;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n81 <= wrap_a (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n93 <= '1' when n81 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n94 <= not n93;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n95 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n96 <= not n95;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n99 <= "0101" when n96 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n100 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n101 <= not n100;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n104 <= "0100" when n101 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n105 <= n104 when n94 = '0' else n99;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n106 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n107 <= not n106;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n110 <= "0011" when n107 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n111 <= n110 when n79 = '0' else n105;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n112 <= n111 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n144 <= wrap_b (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n145 <= '1' when n144 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n146 <= not n145;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n148 <= wrap_b (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n160 <= '1' when n148 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n161 <= not n160;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n162 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n163 <= not n162;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n166 <= "0101" when n163 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n167 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n168 <= not n167;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n171 <= "0100" when n168 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n172 <= n171 when n161 = '0' else n166;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n173 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n174 <= not n173;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n177 <= "0011" when n174 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n178 <= n177 when n146 = '0' else n172;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n179 <= n178 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:736:17
  n182 <= '1' when n112 = "1010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:736:34
  n184 <= '1' when n179 = "1010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:736:23
  n185 <= n182 or n184;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:738:20
  n187 <= '1' when n112 = "0000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:738:37
  n189 <= '1' when n112 = "0001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:738:26
  n190 <= n187 or n189;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:739:20
  n192 <= '1' when n179 = "0000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:738:49
  n193 <= n190 or n192;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:739:37
  n195 <= '1' when n179 = "0001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:739:26
  n196 <= n193 or n195;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:741:19
  n198 <= '1' when n112 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:741:41
  n200 <= '1' when n179 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:741:29
  n201 <= n200 and n198;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:741:7
  n202 <= n196 or n201;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:742:19
  n204 <= '1' when n112 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:742:41
  n206 <= '1' when n179 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:742:29
  n207 <= n206 and n204;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:742:7
  n208 <= n202 or n207;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:746:20
  n211 <= '1' when n112 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:746:41
  n213 <= '1' when n179 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:746:30
  n214 <= n211 or n213;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:749:20
  n217 <= '1' when n112 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:749:41
  n219 <= '1' when n179 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:749:30
  n220 <= n217 or n219;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:752:20
  n223 <= '1' when n112 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:752:43
  n225 <= '1' when n179 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:752:31
  n226 <= n225 and n223;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49
  n332 <= wrap_a (15 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15
  n335 <= wrap_a (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14
  n336 <= n332 & n335;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n367 <= n336 (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n368 <= '1' when n367 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n369 <= not n368;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n371 <= n336 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n383 <= '1' when n371 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n384 <= not n383;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n385 <= n336 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n386 <= not n385;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n389 <= "0101" when n386 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n390 <= n336 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n391 <= not n390;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n394 <= "0100" when n391 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n395 <= n394 when n384 = '0' else n389;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n396 <= n336 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n397 <= not n396;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n400 <= "0011" when n397 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n401 <= n400 when n369 = '0' else n395;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n402 <= n401 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49
  n507 <= wrap_b (15 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15
  n510 <= wrap_b (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14
  n511 <= n507 & n510;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37
  n542 <= n511 (14 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11
  n543 <= '1' when n542 /= (4 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7
  n544 <= not n543;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26
  n546 <= n511 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10
  n558 <= '1' when n546 /= (9 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9
  n559 <= not n558;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15
  n560 <= n511 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32
  n561 <= not n560;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9
  n564 <= "0101" when n561 = '0' else "0110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15
  n565 <= n511 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32
  n566 <= not n565;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9
  n569 <= "0100" when n566 = '0' else "0111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7
  n570 <= n569 when n559 = '0' else n564;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13
  n571 <= n511 (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30
  n572 <= not n571;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7
  n575 <= "0011" when n572 = '0' else "1000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5
  n576 <= n575 when n544 = '0' else n570;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5
  n577 <= n576 when std_logic'('0') = '0' else "1010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27
  n586 <= n336 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7
  n600 <= '1' when n402 = "0110" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n602 <= '1' when n402 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n603 <= n600 or n602;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7
  n606 <= '1' when n402 = "0111" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n608 <= '1' when n402 = "0100" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n609 <= n606 or n608;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42
  n612 <= n336 (14);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35
  n613 <= not n612;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n614 <= n336 (13 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7
  n616 <= '1' when n402 = "1000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n618 <= '1' when n402 = "0011" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n619 <= n616 or n618;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n621 <= '1' when n402 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n622 <= n619 or n621;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n624 <= '1' when n402 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n625 <= n622 or n624;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  n627 <= n625 & n609 & n603;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n627 select n628 <=
    '1' when "100",
    '0' when "010",
    '0' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n627 select n632 <=
    n614 when "100",
    "0001" when "010",
    "0001" when "001",
    "1111" when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n627 select n636 <=
    n613 when "100",
    '1' when "010",
    '1' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n639 <= n636 & n632;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5
  n640 <= n628 & n586;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n642 <= n641 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n643 <= n641 (1 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27
  n652 <= n511 (9 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7
  n666 <= '1' when n577 = "0110" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n668 <= '1' when n577 = "0101" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21
  n669 <= n666 or n668;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7
  n672 <= '1' when n577 = "0111" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n674 <= '1' when n577 = "0100" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25
  n675 <= n672 or n674;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42
  n678 <= n511 (14);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35
  n679 <= not n678;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n680 <= n511 (13 downto 10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7
  n682 <= '1' when n577 = "1000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n684 <= '1' when n577 = "0011" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23
  n685 <= n682 or n684;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n687 <= '1' when n577 = "1001" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36
  n688 <= n685 or n687;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n690 <= '1' when n577 = "0010" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46
  n691 <= n688 or n690;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  n693 <= n691 & n675 & n669;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n693 select n694 <=
    '1' when "100",
    '0' when "010",
    '0' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n693 select n698 <=
    n680 when "100",
    "0001" when "010",
    "0001" when "001",
    "1111" when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5
  with n693 select n702 <=
    n679 when "100",
    '1' when "010",
    '1' when "001",
    '1' when others;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14
  n705 <= n702 & n698;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5
  n706 <= n694 & n652;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n708 <= n707 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n709 <= n707 (1 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:784:24
  n710 <= n639 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:784:43
  n711 <= n710 & n639;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:784:53
  n712 <= std_logic_vector (resize (signed (n705), 6));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:784:53
  n713 <= std_logic_vector (unsigned (n711) - unsigned (n712));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:785:17
  n715 <= '1' when signed (n713) < signed'("110011") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:786:28
  n716 <= n705 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:786:47
  n717 <= n716 & n705;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n718 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n719 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:790:22
  n720 <= '1' when n719 /= (13 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:791:20
  n722 <= '1' when signed (n713) < signed'("000000") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:792:22
  n723 <= std_logic_vector(-signed (n713));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:793:43
  n725 <= std_logic_vector (resize (signed (n723), 31));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n726 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:793:22
  n727 <= std_logic_vector (shift_right (unsigned (n726), to_integer(unsigned (n725))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n728 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:795:28
  n729 <= n705 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:795:47
  n730 <= n729 & n705;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:798:42
  n733 <= std_logic_vector (resize (signed (n723), 31));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16
  n739 <= n723 (3 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n741 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n744 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n746 <= '1' when signed'("00000000000000000000000000001101") < signed (n744) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n747 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n748 <= n747 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n749 <= n748 or n1580;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n750 <= n1580 when n746 = '0' else n749;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n751 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n753 <= '1' when signed'("00000000000000000000000000001100") < signed (n751) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n754 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n755 <= n754 (12);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n756 <= n755 or n750;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n757 <= n750 when n753 = '0' else n756;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n758 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n760 <= '1' when signed'("00000000000000000000000000001011") < signed (n758) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n761 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n762 <= n761 (11);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n763 <= n762 or n757;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n764 <= n757 when n760 = '0' else n763;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n765 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n767 <= '1' when signed'("00000000000000000000000000001010") < signed (n765) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n768 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n769 <= n768 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n770 <= n769 or n764;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n771 <= n764 when n767 = '0' else n770;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n772 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n774 <= '1' when signed'("00000000000000000000000000001001") < signed (n772) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n775 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n776 <= n775 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n777 <= n776 or n771;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n778 <= n771 when n774 = '0' else n777;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n779 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n781 <= '1' when signed'("00000000000000000000000000001000") < signed (n779) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n782 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n783 <= n782 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n784 <= n783 or n778;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n785 <= n778 when n781 = '0' else n784;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n786 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n788 <= '1' when signed'("00000000000000000000000000000111") < signed (n786) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n789 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n790 <= n789 (7);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n791 <= n790 or n785;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n792 <= n785 when n788 = '0' else n791;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n793 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n795 <= '1' when signed'("00000000000000000000000000000110") < signed (n793) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n796 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n797 <= n796 (6);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n798 <= n797 or n792;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n799 <= n792 when n795 = '0' else n798;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n800 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n802 <= '1' when signed'("00000000000000000000000000000101") < signed (n800) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n803 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n804 <= n803 (5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n805 <= n804 or n799;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n806 <= n799 when n802 = '0' else n805;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n807 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n809 <= '1' when signed'("00000000000000000000000000000100") < signed (n807) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n810 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n811 <= n810 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n812 <= n811 or n806;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n813 <= n806 when n809 = '0' else n812;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n814 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n816 <= '1' when signed'("00000000000000000000000000000011") < signed (n814) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n817 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n818 <= n817 (3);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n819 <= n818 or n813;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n820 <= n813 when n816 = '0' else n819;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n821 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n823 <= '1' when signed'("00000000000000000000000000000010") < signed (n821) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n824 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n825 <= n824 (2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n826 <= n825 or n820;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n827 <= n820 when n823 = '0' else n826;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n828 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n830 <= '1' when signed'("00000000000000000000000000000001") < signed (n828) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n831 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n832 <= n831 (1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n833 <= n832 or n827;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n834 <= n827 when n830 = '0' else n833;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n835 <= "0" & n733;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n837 <= '1' when signed'("00000000000000000000000000000000") < signed (n835) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n838 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n839 <= n838 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n840 <= n839 or n834;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n841 <= n834 when n837 = '0' else n840;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:799:20
  n843 <= '1' when n713 = "000000" else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:800:25
  n844 <= n639 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:800:44
  n845 <= n844 & n639;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n846 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n847 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:802:19
  n848 <= '1' when unsigned (n846) > unsigned (n847) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n849 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n850 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n851 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n852 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9
  n853 <= n851 when n848 = '0' else n849;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9
  n854 <= n852 when n848 = '0' else n850;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9
  n857 <= '1' when n848 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:811:20
  n859 <= '1' when signed (n713) > signed'("001101") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:812:28
  n860 <= n639 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:812:47
  n861 <= n860 & n639;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n862 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n863 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:816:22
  n864 <= '1' when n863 /= (13 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:817:20
  n866 <= '1' when signed (n713) > signed'("000000") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:818:43
  n868 <= std_logic_vector (resize (signed (n713), 31));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n869 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:818:22
  n870 <= std_logic_vector (shift_right (unsigned (n869), to_integer(unsigned (n868))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14
  n871 <= n642 & n640 & n643;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:820:28
  n872 <= n639 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:820:47
  n873 <= n872 & n639;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:823:42
  n876 <= std_logic_vector (resize (signed (n713), 31));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16
  n882 <= n713 (3 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n884 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n887 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n889 <= '1' when signed'("00000000000000000000000000001101") < signed (n887) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n890 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n891 <= n890 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n892 <= n891 or n1583;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n893 <= n1583 when n889 = '0' else n892;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n894 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n896 <= '1' when signed'("00000000000000000000000000001100") < signed (n894) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n897 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n898 <= n897 (12);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n899 <= n898 or n893;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n900 <= n893 when n896 = '0' else n899;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n901 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n903 <= '1' when signed'("00000000000000000000000000001011") < signed (n901) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n904 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n905 <= n904 (11);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n906 <= n905 or n900;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n907 <= n900 when n903 = '0' else n906;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n908 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n910 <= '1' when signed'("00000000000000000000000000001010") < signed (n908) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n911 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n912 <= n911 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n913 <= n912 or n907;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n914 <= n907 when n910 = '0' else n913;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n915 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n917 <= '1' when signed'("00000000000000000000000000001001") < signed (n915) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n918 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n919 <= n918 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n920 <= n919 or n914;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n921 <= n914 when n917 = '0' else n920;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n922 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n924 <= '1' when signed'("00000000000000000000000000001000") < signed (n922) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n925 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n926 <= n925 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n927 <= n926 or n921;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n928 <= n921 when n924 = '0' else n927;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n929 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n931 <= '1' when signed'("00000000000000000000000000000111") < signed (n929) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n932 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n933 <= n932 (7);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n934 <= n933 or n928;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n935 <= n928 when n931 = '0' else n934;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n936 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n938 <= '1' when signed'("00000000000000000000000000000110") < signed (n936) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n939 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n940 <= n939 (6);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n941 <= n940 or n935;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n942 <= n935 when n938 = '0' else n941;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n943 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n945 <= '1' when signed'("00000000000000000000000000000101") < signed (n943) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n946 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n947 <= n946 (5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n948 <= n947 or n942;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n949 <= n942 when n945 = '0' else n948;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n950 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n952 <= '1' when signed'("00000000000000000000000000000100") < signed (n950) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n953 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n954 <= n953 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n955 <= n954 or n949;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n956 <= n949 when n952 = '0' else n955;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n957 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n959 <= '1' when signed'("00000000000000000000000000000011") < signed (n957) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n960 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n961 <= n960 (3);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n962 <= n961 or n956;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n963 <= n956 when n959 = '0' else n962;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n964 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n966 <= '1' when signed'("00000000000000000000000000000010") < signed (n964) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n967 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n968 <= n967 (2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n969 <= n968 or n963;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n970 <= n963 when n966 = '0' else n969;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n971 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n973 <= '1' when signed'("00000000000000000000000000000001") < signed (n971) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n974 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n975 <= n974 (1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n976 <= n975 or n970;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n977 <= n970 when n973 = '0' else n976;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n978 <= "0" & n876;  --  uext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12
  n980 <= '1' when signed'("00000000000000000000000000000000") < signed (n978) else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22
  n981 <= n708 & n706 & n709;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19
  n982 <= n981 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23
  n983 <= n982 or n977;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7
  n984 <= n977 when n980 = '0' else n983;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7
  n986 <= (13 downto 0 => 'X') when n866 = '0' else n871;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7
  n988 <= (13 downto 0 => 'X') when n866 = '0' else n870;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7
  n990 <= "XXXXXX" when n866 = '0' else n873;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7
  n993 <= '0' when n866 = '0' else '1';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7
  n995 <= 'X' when n866 = '0' else n984;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7
  n996 <= n986 when n859 = '0' else n862;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7
  n998 <= n988 when n859 = '0' else "00000000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7
  n999 <= n990 when n859 = '0' else n861;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7
  n1001 <= n993 when n859 = '0' else '1';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7
  n1002 <= n995 when n859 = '0' else n864;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7
  n1003 <= n996 when n843 = '0' else n853;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7
  n1004 <= n998 when n843 = '0' else n854;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7
  n1005 <= n999 when n843 = '0' else n845;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7
  n1006 <= n1001 when n843 = '0' else n857;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7
  n1008 <= n1002 when n843 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7
  n1009 <= n1003 when n722 = '0' else n728;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7
  n1010 <= n1004 when n722 = '0' else n727;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7
  n1011 <= n1005 when n722 = '0' else n730;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7
  n1014 <= n1006 when n722 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7
  n1015 <= n1008 when n722 = '0' else n841;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7
  n1016 <= n1009 when n715 = '0' else n718;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7
  n1018 <= n1010 when n715 = '0' else "00000000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7
  n1019 <= n1011 when n715 = '0' else n717;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7
  n1022 <= n1014 when n715 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7
  n1023 <= n1015 when n715 = '0' else n720;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:826:28
  n1024 <= n1018 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:826:32
  n1025 <= n1024 or n1023;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22
  n1026 <= n1018 (13 downto 1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:827:11
  n1027 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:827:23
  n1028 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:827:20
  n1029 <= '1' when n1027 = n1028 else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22
  n1030 <= n1026 & n1025;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:828:26
  n1031 <= std_logic_vector (unsigned (n1016) + unsigned (n1030));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:829:20
  n1032 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22
  n1033 <= n1026 & n1025;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:831:26
  n1034 <= std_logic_vector (unsigned (n1016) - unsigned (n1033));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:833:20
  n1035 <= wrap_a (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:835:20
  n1036 <= wrap_b (15);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:832:9
  n1037 <= n1036 when n1022 = '0' else n1035;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7
  n1038 <= n1034 when n1029 = '0' else n1031;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7
  n1039 <= n1037 when n1029 = '0' else n1032;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:838:10
  n1040 <= '1' when n1038 /= (13 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:838:22
  n1041 <= not n1040;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:838:7
  n1043 <= n1039 when n1041 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1063 <= n1038 (0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1064 <= '1' when n1063 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1066 <= "11111" when n1064 = '0' else "00000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1067 <= n1038 (1);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1068 <= '1' when n1067 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1070 <= n1066 when n1068 = '0' else "00001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1071 <= n1038 (2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1072 <= '1' when n1071 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1074 <= n1070 when n1072 = '0' else "00010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1075 <= n1038 (3);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1076 <= '1' when n1075 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1078 <= n1074 when n1076 = '0' else "00011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1079 <= n1038 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1080 <= '1' when n1079 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1082 <= n1078 when n1080 = '0' else "00100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1083 <= n1038 (5);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1084 <= '1' when n1083 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1086 <= n1082 when n1084 = '0' else "00101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1087 <= n1038 (6);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1088 <= '1' when n1087 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1090 <= n1086 when n1088 = '0' else "00110";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1091 <= n1038 (7);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1092 <= '1' when n1091 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1094 <= n1090 when n1092 = '0' else "00111";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1095 <= n1038 (8);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1096 <= '1' when n1095 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1098 <= n1094 when n1096 = '0' else "01000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1099 <= n1038 (9);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1100 <= '1' when n1099 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1102 <= n1098 when n1100 = '0' else "01001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1103 <= n1038 (10);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1104 <= '1' when n1103 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1106 <= n1102 when n1104 = '0' else "01010";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1107 <= n1038 (11);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1108 <= '1' when n1107 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1110 <= n1106 when n1108 = '0' else "01011";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1111 <= n1038 (12);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1112 <= '1' when n1111 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1114 <= n1110 when n1112 = '0' else "01100";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1115 <= n1038 (13);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1116 <= '1' when n1115 = '1' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1118 <= n1114 when n1116 = '0' else "01101";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16
  n1119 <= std_logic_vector (resize (signed (n1118), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16
  n1121 <= std_logic_vector (unsigned (n1119) - unsigned'("00000000000000000000000000001010"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33
  n1123 <= std_logic_vector (unsigned (n1121) - unsigned'("00000000000000000000000000000010"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:422:12
  n1125 <= std_logic_vector (resize (signed (n1019), 7));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39
  n1126 <= n1123 (6 downto 0);  --  trunc
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39
  n1127 <= std_logic_vector (unsigned (n1125) + unsigned (n1126));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9
  n1129 <= '1' when n1038 /= (13 downto 0 => '0') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20
  n1130 <= not n1129;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17
  n1132 <= '1' when signed (n1127) <= signed'("1110000") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55
  n1134 <= '1' and n1132;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7
  n1138 <= n1134 or '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15
  n1140 <= '1' when signed (n1127) >= signed'("1100110") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9
  n1142 <= '1' and n1140;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38
  n1145 <= std_logic_vector (unsigned (n1019) + unsigned'("001111"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20
  n1146 <= std_logic_vector (resize (signed (n1145), 32));  --  sext
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19
  n1147 <= std_logic_vector(-signed (n1146));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n1149 <= n1127 when n1160 = '0' else "1110000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n1150 <= n1123 when n1161 = '0' else n1147;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7
  n1153 <= '1' when n1142 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16
  n1156 <= '1' when signed (n1127) > signed'("0001110") else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5
  n1159 <= '0' when n1156 = '0' else '1';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n1160 <= n1142 and n1138;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n1161 <= n1142 and n1138;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n1163 <= '0' when n1138 = '0' else n1153;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5
  n1165 <= n1159 when n1138 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n1166 <= n1149 when n1130 = '0' else n1127;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n1167 <= n1150 when n1130 = '0' else n1123;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n1169 <= n1163 when n1130 = '0' else '1';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5
  n1172 <= n1165 when n1130 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n1176 <= std_logic_vector (shift_right (unsigned (n1038), to_integer(unsigned (n1167))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n1177 <= std_logic_vector(-signed (n1167));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n1178 <= std_logic_vector (shift_left (unsigned (n1038), to_integer (unsigned (n1177))));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n1179 <= n1167 (31);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23
  n1180 <= n1176 when n1179 = '0' else n1178;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38
  n1296 <= n1180 (11 downto 2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8
  n1301 <= '1' when n1296 = (9 downto 0 => '1') else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29
  n1303 <= std_logic_vector (unsigned (n1166) + unsigned'("0000001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29
  n1305 <= std_logic_vector (unsigned (n1296) + unsigned'("0000000001"));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5
  n1307 <= n1305 when n1301 = '0' else "0000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7
  n1308 <= n1166 when n1311 = '0' else n1303;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26
  n1309 <= n1180 (11 downto 2);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7
  n1310 <= n1309 when std_logic'('0') = '0' else n1307;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7
  n1311 <= n1301 and '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55
  n1313 <= n1308 (4);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45
  n1314 <= not n1313;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14
  n1315 <= n1308 (3 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14
  n1316 <= n1314 & n1315;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5
  n1326 <= n1316 & n1310;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5
  n1328 <= n1326 when n1172 = '0' else "111110000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5
  n1331 <= 'X' when n1172 = '0' else '0';
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5
  n1348 <= n1331 & n1328;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5
  n1350 <= n1348 when n1169 = '0' else "0000000000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14
  n1358 <= n1350 (14 downto 0);
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14
  n1359 <= n1043 & n1358;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:752:5
  n1363 <= n1359 when n226 = '0' else "1000000000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:749:5
  n1402 <= n1363 when n220 = '0' else "1111110000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:746:5
  n1438 <= n1402 when n214 = '0' else "0111110000000000";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:738:5
  n1474 <= n1438 when n208 = '0' else "0111110000000001";
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:736:5
  n1510 <= n1474 when n185 = '0' else (15 downto 0 => 'X');
  -- ../src/fadd16.vhd:35:13
  n1561 <= ffy (95 downto 0);
  -- ../src/fadd16.vhd:35:37
  n1562 <= n1561 & res;
  -- ../src/fadd16.vhd:36:20
  n1565 <= ffy (111 downto 96);
  -- ../src/fadd16.vhd:35:3
  process (wrap_clk)
  begin
    if rising_edge (wrap_clk) then
      n1577 <= n1562;
    end if;
  end process;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16
  n1579 <= "XX" & n741;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16
  n1580 <= n1579 (to_integer (unsigned (n739)));
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16
  n1582 <= "XX" & n884;
  -- ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16
  n1583 <= n1582 (to_integer (unsigned (n882)));
end rtl;
