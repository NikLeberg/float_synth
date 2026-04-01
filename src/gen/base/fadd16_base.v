module fadd16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  reg [15:0] res;
  reg [111:0] ffy;
  wire [4:0] n77;
  wire n78;
  wire n79;
  wire [9:0] n81;
  wire n93;
  wire n94;
  wire n95;
  wire n96;
  wire [3:0] n99;
  wire n100;
  wire n101;
  wire [3:0] n104;
  wire [3:0] n105;
  wire n106;
  wire n107;
  wire [3:0] n110;
  wire [3:0] n111;
  wire [3:0] n112;
  wire [4:0] n144;
  wire n145;
  wire n146;
  wire [9:0] n148;
  wire n160;
  wire n161;
  wire n162;
  wire n163;
  wire [3:0] n166;
  wire n167;
  wire n168;
  wire [3:0] n171;
  wire [3:0] n172;
  wire n173;
  wire n174;
  wire [3:0] n177;
  wire [3:0] n178;
  wire [3:0] n179;
  wire n182;
  wire n184;
  wire n185;
  wire n187;
  wire n189;
  wire n190;
  wire n192;
  wire n193;
  wire n195;
  wire n196;
  wire n198;
  wire n200;
  wire n201;
  wire n202;
  wire n204;
  wire n206;
  wire n207;
  wire n208;
  wire n211;
  wire n213;
  wire n214;
  wire n217;
  wire n219;
  wire n220;
  wire n223;
  wire n225;
  wire n226;
  wire [5:0] n332;
  wire [9:0] n335;
  wire [15:0] n336;
  wire [4:0] n367;
  wire n368;
  wire n369;
  wire [9:0] n371;
  wire n383;
  wire n384;
  wire n385;
  wire n386;
  wire [3:0] n389;
  wire n390;
  wire n391;
  wire [3:0] n394;
  wire [3:0] n395;
  wire n396;
  wire n397;
  wire [3:0] n400;
  wire [3:0] n401;
  wire [3:0] n402;
  wire [5:0] n507;
  wire [9:0] n510;
  wire [15:0] n511;
  wire [4:0] n542;
  wire n543;
  wire n544;
  wire [9:0] n546;
  wire n558;
  wire n559;
  wire n560;
  wire n561;
  wire [3:0] n564;
  wire n565;
  wire n566;
  wire [3:0] n569;
  wire [3:0] n570;
  wire n571;
  wire n572;
  wire [3:0] n575;
  wire [3:0] n576;
  wire [3:0] n577;
  wire [9:0] n586;
  wire n600;
  wire n602;
  wire n603;
  wire n606;
  wire n608;
  wire n609;
  wire n612;
  wire n613;
  wire [3:0] n614;
  wire n616;
  wire n618;
  wire n619;
  wire n621;
  wire n622;
  wire n624;
  wire n625;
  wire [2:0] n627;
  reg n628;
  reg [3:0] n632;
  reg n636;
  wire [4:0] n639;
  wire [10:0] n640;
  localparam [13:0] n641 = 14'b00000000000000;
  wire n642;
  wire [1:0] n643;
  wire [9:0] n652;
  wire n666;
  wire n668;
  wire n669;
  wire n672;
  wire n674;
  wire n675;
  wire n678;
  wire n679;
  wire [3:0] n680;
  wire n682;
  wire n684;
  wire n685;
  wire n687;
  wire n688;
  wire n690;
  wire n691;
  wire [2:0] n693;
  reg n694;
  reg [3:0] n698;
  reg n702;
  wire [4:0] n705;
  wire [10:0] n706;
  localparam [13:0] n707 = 14'b00000000000000;
  wire n708;
  wire [1:0] n709;
  wire n710;
  wire [5:0] n711;
  wire [5:0] n712;
  wire [5:0] n713;
  wire n715;
  wire n716;
  wire [5:0] n717;
  wire [13:0] n718;
  wire [13:0] n719;
  wire n720;
  wire n722;
  wire [5:0] n723;
  wire [30:0] n725;
  wire [13:0] n726;
  wire [13:0] n727;
  wire [13:0] n728;
  wire n729;
  wire [5:0] n730;
  wire [30:0] n733;
  wire [3:0] n739;
  wire [13:0] n741;
  wire [31:0] n744;
  wire n746;
  wire [13:0] n747;
  wire n748;
  wire n749;
  wire n750;
  wire [31:0] n751;
  wire n753;
  wire [13:0] n754;
  wire n755;
  wire n756;
  wire n757;
  wire [31:0] n758;
  wire n760;
  wire [13:0] n761;
  wire n762;
  wire n763;
  wire n764;
  wire [31:0] n765;
  wire n767;
  wire [13:0] n768;
  wire n769;
  wire n770;
  wire n771;
  wire [31:0] n772;
  wire n774;
  wire [13:0] n775;
  wire n776;
  wire n777;
  wire n778;
  wire [31:0] n779;
  wire n781;
  wire [13:0] n782;
  wire n783;
  wire n784;
  wire n785;
  wire [31:0] n786;
  wire n788;
  wire [13:0] n789;
  wire n790;
  wire n791;
  wire n792;
  wire [31:0] n793;
  wire n795;
  wire [13:0] n796;
  wire n797;
  wire n798;
  wire n799;
  wire [31:0] n800;
  wire n802;
  wire [13:0] n803;
  wire n804;
  wire n805;
  wire n806;
  wire [31:0] n807;
  wire n809;
  wire [13:0] n810;
  wire n811;
  wire n812;
  wire n813;
  wire [31:0] n814;
  wire n816;
  wire [13:0] n817;
  wire n818;
  wire n819;
  wire n820;
  wire [31:0] n821;
  wire n823;
  wire [13:0] n824;
  wire n825;
  wire n826;
  wire n827;
  wire [31:0] n828;
  wire n830;
  wire [13:0] n831;
  wire n832;
  wire n833;
  wire n834;
  wire [31:0] n835;
  wire n837;
  wire [13:0] n838;
  wire n839;
  wire n840;
  wire n841;
  wire n843;
  wire n844;
  wire [5:0] n845;
  wire [13:0] n846;
  wire [13:0] n847;
  wire n848;
  wire [13:0] n849;
  wire [13:0] n850;
  wire [13:0] n851;
  wire [13:0] n852;
  wire [13:0] n853;
  wire [13:0] n854;
  wire n857;
  wire n859;
  wire n860;
  wire [5:0] n861;
  wire [13:0] n862;
  wire [13:0] n863;
  wire n864;
  wire n866;
  wire [30:0] n868;
  wire [13:0] n869;
  wire [13:0] n870;
  wire [13:0] n871;
  wire n872;
  wire [5:0] n873;
  wire [30:0] n876;
  wire [3:0] n882;
  wire [13:0] n884;
  wire [31:0] n887;
  wire n889;
  wire [13:0] n890;
  wire n891;
  wire n892;
  wire n893;
  wire [31:0] n894;
  wire n896;
  wire [13:0] n897;
  wire n898;
  wire n899;
  wire n900;
  wire [31:0] n901;
  wire n903;
  wire [13:0] n904;
  wire n905;
  wire n906;
  wire n907;
  wire [31:0] n908;
  wire n910;
  wire [13:0] n911;
  wire n912;
  wire n913;
  wire n914;
  wire [31:0] n915;
  wire n917;
  wire [13:0] n918;
  wire n919;
  wire n920;
  wire n921;
  wire [31:0] n922;
  wire n924;
  wire [13:0] n925;
  wire n926;
  wire n927;
  wire n928;
  wire [31:0] n929;
  wire n931;
  wire [13:0] n932;
  wire n933;
  wire n934;
  wire n935;
  wire [31:0] n936;
  wire n938;
  wire [13:0] n939;
  wire n940;
  wire n941;
  wire n942;
  wire [31:0] n943;
  wire n945;
  wire [13:0] n946;
  wire n947;
  wire n948;
  wire n949;
  wire [31:0] n950;
  wire n952;
  wire [13:0] n953;
  wire n954;
  wire n955;
  wire n956;
  wire [31:0] n957;
  wire n959;
  wire [13:0] n960;
  wire n961;
  wire n962;
  wire n963;
  wire [31:0] n964;
  wire n966;
  wire [13:0] n967;
  wire n968;
  wire n969;
  wire n970;
  wire [31:0] n971;
  wire n973;
  wire [13:0] n974;
  wire n975;
  wire n976;
  wire n977;
  wire [31:0] n978;
  wire n980;
  wire [13:0] n981;
  wire n982;
  wire n983;
  wire n984;
  wire [13:0] n986;
  wire [13:0] n988;
  wire [5:0] n990;
  wire n993;
  wire n995;
  wire [13:0] n996;
  wire [13:0] n998;
  wire [5:0] n999;
  wire n1001;
  wire n1002;
  wire [13:0] n1003;
  wire [13:0] n1004;
  wire [5:0] n1005;
  wire n1006;
  wire n1008;
  wire [13:0] n1009;
  wire [13:0] n1010;
  wire [5:0] n1011;
  wire n1014;
  wire n1015;
  wire [13:0] n1016;
  wire [13:0] n1018;
  wire [5:0] n1019;
  wire n1022;
  wire n1023;
  wire n1024;
  wire n1025;
  wire [12:0] n1026;
  wire n1027;
  wire n1028;
  wire n1029;
  wire [13:0] n1030;
  wire [13:0] n1031;
  wire n1032;
  wire [13:0] n1033;
  wire [13:0] n1034;
  wire n1035;
  wire n1036;
  wire n1037;
  wire [13:0] n1038;
  wire n1039;
  wire n1040;
  wire n1041;
  wire n1043;
  wire n1063;
  wire n1064;
  wire [4:0] n1066;
  wire n1067;
  wire n1068;
  wire [4:0] n1070;
  wire n1071;
  wire n1072;
  wire [4:0] n1074;
  wire n1075;
  wire n1076;
  wire [4:0] n1078;
  wire n1079;
  wire n1080;
  wire [4:0] n1082;
  wire n1083;
  wire n1084;
  wire [4:0] n1086;
  wire n1087;
  wire n1088;
  wire [4:0] n1090;
  wire n1091;
  wire n1092;
  wire [4:0] n1094;
  wire n1095;
  wire n1096;
  wire [4:0] n1098;
  wire n1099;
  wire n1100;
  wire [4:0] n1102;
  wire n1103;
  wire n1104;
  wire [4:0] n1106;
  wire n1107;
  wire n1108;
  wire [4:0] n1110;
  wire n1111;
  wire n1112;
  wire [4:0] n1114;
  wire n1115;
  wire n1116;
  wire [4:0] n1118;
  wire [31:0] n1119;
  wire [31:0] n1121;
  wire [31:0] n1123;
  wire [6:0] n1125;
  wire [6:0] n1126;
  wire [6:0] n1127;
  wire n1129;
  wire n1130;
  wire n1132;
  wire n1134;
  wire n1138;
  wire n1140;
  wire n1142;
  wire [5:0] n1145;
  wire [31:0] n1146;
  wire [31:0] n1147;
  wire [6:0] n1149;
  wire [31:0] n1150;
  wire n1153;
  wire n1156;
  wire n1159;
  wire n1160;
  wire n1161;
  wire n1163;
  wire n1165;
  wire [6:0] n1166;
  wire [31:0] n1167;
  wire n1169;
  wire n1172;
  wire [13:0] n1176;
  wire [31:0] n1177;
  wire [13:0] n1178;
  wire n1179;
  wire [13:0] n1180;
  wire [9:0] n1296;
  wire n1301;
  wire [6:0] n1303;
  wire [9:0] n1305;
  wire [9:0] n1307;
  wire [6:0] n1308;
  wire [9:0] n1309;
  wire [9:0] n1310;
  wire n1311;
  wire n1313;
  wire n1314;
  wire [3:0] n1315;
  wire [4:0] n1316;
  wire [14:0] n1326;
  wire [14:0] n1328;
  wire n1331;
  wire [15:0] n1348;
  wire [15:0] n1350;
  wire [14:0] n1358;
  wire [15:0] n1359;
  wire [15:0] n1363;
  wire [15:0] n1402;
  wire [15:0] n1438;
  wire [15:0] n1474;
  wire [15:0] n1510;
  wire [95:0] n1561;
  wire [111:0] n1562;
  wire [15:0] n1565;
  reg [111:0] n1577;
  wire [15:0] n1579;
  wire n1580;
  wire [15:0] n1582;
  wire n1583;
  assign y = n1565; //(module output)
  /*# ../src/fadd16.vhd:30:10 */
  always @*
    res = n1510; // (isignal)
  initial
    res = 16'b0000000000000000;
  /*# ../src/fadd16.vhd:31:10 */
  always @*
    ffy = n1577; // (isignal)
  initial
    ffy = 112'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n77 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n78 = |(n77);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n79 = ~n78;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n81 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n93 = |(n81);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n94 = ~n93;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n95 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n96 = ~n95;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n99 = n96 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n100 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n101 = ~n100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n104 = n101 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n105 = n94 ? n99 : n104;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n106 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n107 = ~n106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n110 = n107 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n111 = n79 ? n105 : n110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n112 = 1'b0 ? 4'b1010 : n111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n144 = b[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n145 = |(n144);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n146 = ~n145;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n148 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n160 = |(n148);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n161 = ~n160;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n162 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n163 = ~n162;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n166 = n163 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n167 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n168 = ~n167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n171 = n168 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n172 = n161 ? n166 : n171;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n173 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n174 = ~n173;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n177 = n174 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n178 = n146 ? n172 : n177;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n179 = 1'b0 ? 4'b1010 : n178;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:17 */
  assign n182 = n112 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:34 */
  assign n184 = n179 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:23 */
  assign n185 = n182 | n184;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:20 */
  assign n187 = n112 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:37 */
  assign n189 = n112 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:26 */
  assign n190 = n187 | n189;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:20 */
  assign n192 = n179 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:49 */
  assign n193 = n190 | n192;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:37 */
  assign n195 = n179 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:26 */
  assign n196 = n193 | n195;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:19 */
  assign n198 = n112 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:41 */
  assign n200 = n179 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:29 */
  assign n201 = n200 & n198;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:7 */
  assign n202 = n196 | n201;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:19 */
  assign n204 = n112 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:41 */
  assign n206 = n179 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:29 */
  assign n207 = n206 & n204;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:7 */
  assign n208 = n202 | n207;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:20 */
  assign n211 = n112 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:41 */
  assign n213 = n179 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:30 */
  assign n214 = n211 | n213;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:20 */
  assign n217 = n112 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:41 */
  assign n219 = n179 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:30 */
  assign n220 = n217 | n219;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:20 */
  assign n223 = n112 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:43 */
  assign n225 = n179 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:31 */
  assign n226 = n225 & n223;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n332 = a[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n335 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n336 = {n332, n335};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n367 = n336[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n368 = |(n367);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n369 = ~n368;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n371 = n336[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n383 = |(n371);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n384 = ~n383;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n385 = n336[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n386 = ~n385;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n389 = n386 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n390 = n336[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n391 = ~n390;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n394 = n391 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n395 = n384 ? n389 : n394;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n396 = n336[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n397 = ~n396;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n400 = n397 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n401 = n369 ? n395 : n400;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n402 = 1'b0 ? 4'b1010 : n401;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n507 = b[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n510 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n511 = {n507, n510};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n542 = n511[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n543 = |(n542);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n544 = ~n543;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n546 = n511[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n558 = |(n546);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n559 = ~n558;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n560 = n511[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n561 = ~n560;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n564 = n561 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n565 = n511[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n566 = ~n565;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n569 = n566 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n570 = n559 ? n564 : n569;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n571 = n511[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n572 = ~n571;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n575 = n572 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n576 = n544 ? n570 : n575;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n577 = 1'b0 ? 4'b1010 : n576;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n586 = n336[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n600 = n402 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n602 = n402 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n603 = n600 | n602;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n606 = n402 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n608 = n402 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n609 = n606 | n608;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n612 = n336[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n613 = ~n612;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n614 = n336[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n616 = n402 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n618 = n402 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n619 = n616 | n618;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n621 = n402 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n622 = n619 | n621;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n624 = n402 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n625 = n622 | n624;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n627 = {n625, n609, n603};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n627)
      3'b100: n628 = 1'b1;
      3'b010: n628 = 1'b0;
      3'b001: n628 = 1'b0;
      default: n628 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n627)
      3'b100: n632 = n614;
      3'b010: n632 = 4'b0001;
      3'b001: n632 = 4'b0001;
      default: n632 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n627)
      3'b100: n636 = n613;
      3'b010: n636 = 1'b1;
      3'b001: n636 = 1'b1;
      default: n636 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n639 = {n636, n632};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n640 = {n628, n586};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n642 = n641[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n643 = n641[1:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n652 = n511[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n666 = n577 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n668 = n577 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n669 = n666 | n668;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n672 = n577 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n674 = n577 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n675 = n672 | n674;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n678 = n511[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n679 = ~n678;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n680 = n511[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n682 = n577 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n684 = n577 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n685 = n682 | n684;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n687 = n577 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n688 = n685 | n687;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n690 = n577 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n691 = n688 | n690;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n693 = {n691, n675, n669};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n693)
      3'b100: n694 = 1'b1;
      3'b010: n694 = 1'b0;
      3'b001: n694 = 1'b0;
      default: n694 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n693)
      3'b100: n698 = n680;
      3'b010: n698 = 4'b0001;
      3'b001: n698 = 4'b0001;
      default: n698 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n693)
      3'b100: n702 = n679;
      3'b010: n702 = 1'b1;
      3'b001: n702 = 1'b1;
      default: n702 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n705 = {n702, n698};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n706 = {n694, n652};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n708 = n707[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n709 = n707[1:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:24 */
  assign n710 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:43 */
  assign n711 = {n710, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:53 */
  assign n712 = {{1{n705[4]}}, n705}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:53 */
  assign n713 = n711 - n712;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:17 */
  assign n715 = $signed(n713) < $signed(6'b110011);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:786:28 */
  assign n716 = n705[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:786:47 */
  assign n717 = {n716, n705};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n718 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n719 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:790:22 */
  assign n720 = |(n719);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:20 */
  assign n722 = $signed(n713) < $signed(6'b000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:792:22 */
  assign n723 = -n713;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:793:43 */
  assign n725 = {{25{n723[5]}}, n723}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n726 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:793:22 */
  assign n727 = n726 >> n725;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n728 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:795:28 */
  assign n729 = n705[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:795:47 */
  assign n730 = {n729, n705};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:798:42 */
  assign n733 = {{25{n723[5]}}, n723}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n739 = n723[3:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n741 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n744 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n746 = $signed(32'b00000000000000000000000000001101) < $signed(n744);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n747 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n748 = n747[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n749 = n748 | n1580;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n750 = n746 ? n749 : n1580;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n751 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n753 = $signed(32'b00000000000000000000000000001100) < $signed(n751);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n754 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n755 = n754[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n756 = n755 | n750;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n757 = n753 ? n756 : n750;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n758 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n760 = $signed(32'b00000000000000000000000000001011) < $signed(n758);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n761 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n762 = n761[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n763 = n762 | n757;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n764 = n760 ? n763 : n757;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n765 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n767 = $signed(32'b00000000000000000000000000001010) < $signed(n765);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n768 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n769 = n768[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n770 = n769 | n764;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n771 = n767 ? n770 : n764;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n772 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n774 = $signed(32'b00000000000000000000000000001001) < $signed(n772);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n775 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n776 = n775[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n777 = n776 | n771;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n778 = n774 ? n777 : n771;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n779 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n781 = $signed(32'b00000000000000000000000000001000) < $signed(n779);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n782 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n783 = n782[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n784 = n783 | n778;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n785 = n781 ? n784 : n778;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n786 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n788 = $signed(32'b00000000000000000000000000000111) < $signed(n786);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n789 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n790 = n789[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n791 = n790 | n785;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n792 = n788 ? n791 : n785;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n793 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n795 = $signed(32'b00000000000000000000000000000110) < $signed(n793);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n796 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n797 = n796[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n798 = n797 | n792;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n799 = n795 ? n798 : n792;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n800 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n802 = $signed(32'b00000000000000000000000000000101) < $signed(n800);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n803 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n804 = n803[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n805 = n804 | n799;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n806 = n802 ? n805 : n799;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n807 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n809 = $signed(32'b00000000000000000000000000000100) < $signed(n807);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n810 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n811 = n810[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n812 = n811 | n806;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n813 = n809 ? n812 : n806;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n814 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n816 = $signed(32'b00000000000000000000000000000011) < $signed(n814);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n817 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n818 = n817[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n819 = n818 | n813;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n820 = n816 ? n819 : n813;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n821 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n823 = $signed(32'b00000000000000000000000000000010) < $signed(n821);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n824 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n825 = n824[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n826 = n825 | n820;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n827 = n823 ? n826 : n820;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n828 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n830 = $signed(32'b00000000000000000000000000000001) < $signed(n828);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n831 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n832 = n831[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n833 = n832 | n827;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n834 = n830 ? n833 : n827;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n835 = {1'b0, n733};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n837 = $signed(32'b00000000000000000000000000000000) < $signed(n835);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n838 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n839 = n838[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n840 = n839 | n834;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n841 = n837 ? n840 : n834;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:20 */
  assign n843 = n713 == 6'b000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:800:25 */
  assign n844 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:800:44 */
  assign n845 = {n844, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n846 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n847 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:19 */
  assign n848 = $unsigned(n846) > $unsigned(n847);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n849 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n850 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n851 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n852 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n853 = n848 ? n849 : n851;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n854 = n848 ? n850 : n852;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n857 = n848 ? 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:20 */
  assign n859 = $signed(n713) > $signed(6'b001101);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:812:28 */
  assign n860 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:812:47 */
  assign n861 = {n860, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n862 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n863 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:816:22 */
  assign n864 = |(n863);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:20 */
  assign n866 = $signed(n713) > $signed(6'b000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:818:43 */
  assign n868 = {{25{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n869 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:818:22 */
  assign n870 = n869 >> n868;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n871 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:820:28 */
  assign n872 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:820:47 */
  assign n873 = {n872, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:823:42 */
  assign n876 = {{25{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n882 = n713[3:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n884 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n887 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n889 = $signed(32'b00000000000000000000000000001101) < $signed(n887);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n890 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n891 = n890[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n892 = n891 | n1583;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n893 = n889 ? n892 : n1583;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n894 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n896 = $signed(32'b00000000000000000000000000001100) < $signed(n894);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n897 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n898 = n897[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n899 = n898 | n893;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n900 = n896 ? n899 : n893;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n901 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n903 = $signed(32'b00000000000000000000000000001011) < $signed(n901);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n904 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n905 = n904[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n906 = n905 | n900;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n907 = n903 ? n906 : n900;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n908 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n910 = $signed(32'b00000000000000000000000000001010) < $signed(n908);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n911 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n912 = n911[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n913 = n912 | n907;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n914 = n910 ? n913 : n907;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n915 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n917 = $signed(32'b00000000000000000000000000001001) < $signed(n915);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n918 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n919 = n918[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n920 = n919 | n914;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n921 = n917 ? n920 : n914;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n922 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n924 = $signed(32'b00000000000000000000000000001000) < $signed(n922);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n925 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n926 = n925[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n927 = n926 | n921;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n928 = n924 ? n927 : n921;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n929 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n931 = $signed(32'b00000000000000000000000000000111) < $signed(n929);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n932 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n933 = n932[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n934 = n933 | n928;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n935 = n931 ? n934 : n928;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n936 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n938 = $signed(32'b00000000000000000000000000000110) < $signed(n936);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n939 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n940 = n939[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n941 = n940 | n935;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n942 = n938 ? n941 : n935;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n943 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n945 = $signed(32'b00000000000000000000000000000101) < $signed(n943);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n946 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n947 = n946[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n948 = n947 | n942;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n949 = n945 ? n948 : n942;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n950 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n952 = $signed(32'b00000000000000000000000000000100) < $signed(n950);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n953 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n954 = n953[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n955 = n954 | n949;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n956 = n952 ? n955 : n949;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n957 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n959 = $signed(32'b00000000000000000000000000000011) < $signed(n957);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n960 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n961 = n960[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n962 = n961 | n956;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n963 = n959 ? n962 : n956;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n964 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n966 = $signed(32'b00000000000000000000000000000010) < $signed(n964);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n967 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n968 = n967[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n969 = n968 | n963;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n970 = n966 ? n969 : n963;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n971 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n973 = $signed(32'b00000000000000000000000000000001) < $signed(n971);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n974 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n975 = n974[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n976 = n975 | n970;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n977 = n973 ? n976 : n970;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n978 = {1'b0, n876};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n980 = $signed(32'b00000000000000000000000000000000) < $signed(n978);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n981 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n982 = n981[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n983 = n982 | n977;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n984 = n980 ? n983 : n977;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n986 = n866 ? n871 : 14'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n988 = n866 ? n870 : 14'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n990 = n866 ? n873 : 6'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n993 = n866 ? 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n995 = n866 ? n984 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n996 = n859 ? n862 : n986;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n998 = n859 ? 14'b00000000000000 : n988;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n999 = n859 ? n861 : n990;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1001 = n859 ? 1'b1 : n993;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1002 = n859 ? n864 : n995;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1003 = n843 ? n853 : n996;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1004 = n843 ? n854 : n998;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1005 = n843 ? n845 : n999;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1006 = n843 ? n857 : n1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1008 = n843 ? 1'b0 : n1002;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1009 = n722 ? n728 : n1003;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1010 = n722 ? n727 : n1004;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1011 = n722 ? n730 : n1005;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1014 = n722 ? 1'b0 : n1006;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1015 = n722 ? n841 : n1008;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1016 = n715 ? n718 : n1009;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1018 = n715 ? 14'b00000000000000 : n1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1019 = n715 ? n717 : n1011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1022 = n715 ? 1'b0 : n1014;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1023 = n715 ? n720 : n1015;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:826:28 */
  assign n1024 = n1018[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:826:32 */
  assign n1025 = n1024 | n1023;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1026 = n1018[13:1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:11 */
  assign n1027 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:23 */
  assign n1028 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:20 */
  assign n1029 = n1027 == n1028;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1030 = {n1026, n1025};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:828:26 */
  assign n1031 = n1016 + n1030;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:829:20 */
  assign n1032 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1033 = {n1026, n1025};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:831:26 */
  assign n1034 = n1016 - n1033;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:833:20 */
  assign n1035 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:835:20 */
  assign n1036 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:832:9 */
  assign n1037 = n1022 ? n1035 : n1036;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7 */
  assign n1038 = n1029 ? n1031 : n1034;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7 */
  assign n1039 = n1029 ? n1032 : n1037;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:10 */
  assign n1040 = |(n1038);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:22 */
  assign n1041 = ~n1040;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:7 */
  assign n1043 = n1041 ? 1'b0 : n1039;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1063 = n1038[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1064 = n1063 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1066 = n1064 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1067 = n1038[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1068 = n1067 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1070 = n1068 ? 5'b00001 : n1066;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1071 = n1038[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1072 = n1071 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1074 = n1072 ? 5'b00010 : n1070;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1075 = n1038[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1076 = n1075 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1078 = n1076 ? 5'b00011 : n1074;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1079 = n1038[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1080 = n1079 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1082 = n1080 ? 5'b00100 : n1078;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1083 = n1038[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1084 = n1083 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1086 = n1084 ? 5'b00101 : n1082;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1087 = n1038[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1088 = n1087 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1090 = n1088 ? 5'b00110 : n1086;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1091 = n1038[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1092 = n1091 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1094 = n1092 ? 5'b00111 : n1090;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1095 = n1038[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1096 = n1095 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1098 = n1096 ? 5'b01000 : n1094;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1099 = n1038[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1100 = n1099 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1102 = n1100 ? 5'b01001 : n1098;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1103 = n1038[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1104 = n1103 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1106 = n1104 ? 5'b01010 : n1102;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1107 = n1038[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1108 = n1107 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1110 = n1108 ? 5'b01011 : n1106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1111 = n1038[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1112 = n1111 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1114 = n1112 ? 5'b01100 : n1110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1115 = n1038[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1116 = n1115 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1118 = n1116 ? 5'b01101 : n1114;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1119 = {{27{n1118[4]}}, n1118}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n1121 = n1119 - 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n1123 = n1121 - 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:12 */
  assign n1125 = {{1{n1019[5]}}, n1019}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1126 = n1123[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1127 = n1125 + n1126;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n1129 = |(n1038);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n1130 = ~n1129;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n1132 = $signed(n1127) <= $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n1134 = 1'b1 & n1132;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n1138 = n1134 | 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n1140 = $signed(n1127) >= $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n1142 = 1'b1 & n1140;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n1145 = n1019 + 6'b001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n1146 = {{26{n1145[5]}}, n1145}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n1147 = -n1146;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1149 = n1160 ? 7'b1110000 : n1127;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1150 = n1161 ? n1147 : n1123;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n1153 = n1142 ? 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n1156 = $signed(n1127) > $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n1159 = n1156 ? 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1160 = n1142 & n1138;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1161 = n1142 & n1138;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1163 = n1138 ? n1153 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1165 = n1138 ? 1'b0 : n1159;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1166 = n1130 ? n1127 : n1149;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1167 = n1130 ? n1123 : n1150;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1169 = n1130 ? 1'b1 : n1163;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1172 = n1130 ? 1'b0 : n1165;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1176 = n1038 >> n1167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1177 = -n1167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1178 = n1038 << n1177;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1179 = n1167[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1180 = n1179 ? n1178 : n1176;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1296 = n1180[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1301 = &(n1296);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1303 = n1166 + 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1305 = n1296 + 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1307 = n1301 ? 10'b0000000000 : n1305;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1308 = n1311 ? n1303 : n1166;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1309 = n1180[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1310 = 1'b0 ? n1307 : n1309;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1311 = n1301 & 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1313 = n1308[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1314 = ~n1313;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1315 = n1308[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1316 = {n1314, n1315};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1326 = {n1316, n1310};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1328 = n1172 ? 15'b111110000000000 : n1326;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1331 = n1172 ? 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1348 = {n1331, n1328};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1350 = n1169 ? 16'b0000000000000000 : n1348;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1358 = n1350[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1359 = {n1043, n1358};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:5 */
  assign n1363 = n226 ? 16'b1000000000000000 : n1359;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:5 */
  assign n1402 = n220 ? 16'b1111110000000000 : n1363;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:5 */
  assign n1438 = n214 ? 16'b0111110000000000 : n1402;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:5 */
  assign n1474 = n208 ? 16'b0111110000000001 : n1438;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:5 */
  assign n1510 = n185 ? 16'bX : n1474;
  /*# ../src/fadd16.vhd:35:13 */
  assign n1561 = ffy[95:0]; // extract
  /*# ../src/fadd16.vhd:35:37 */
  assign n1562 = {n1561, res};
  /*# ../src/fadd16.vhd:36:20 */
  assign n1565 = ffy[111:96]; // extract
  /*# ../src/fadd16.vhd:35:3 */
  always @(posedge clk)
    n1577 <= n1562;
  initial
    n1577 = 112'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1579 = {2'bX, n741};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1580 = n1579[n739 * 1 +: 1]; //(Bmux)
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1582 = {2'bX, n884};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1583 = n1582[n882 * 1 +: 1]; //(Bmux)
endmodule

