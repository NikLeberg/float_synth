module fadd16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  wire [15:0] res;
  reg [111:0] ffy;
  wire [4:0] n76;
  wire n77;
  wire n78;
  wire [9:0] n80;
  wire n92;
  wire n93;
  wire n94;
  wire n95;
  wire [3:0] n98;
  wire n99;
  wire n100;
  wire [3:0] n103;
  wire [3:0] n104;
  wire n105;
  wire n106;
  wire [3:0] n109;
  wire [3:0] n110;
  wire [3:0] n111;
  wire [4:0] n143;
  wire n144;
  wire n145;
  wire [9:0] n147;
  wire n159;
  wire n160;
  wire n161;
  wire n162;
  wire [3:0] n165;
  wire n166;
  wire n167;
  wire [3:0] n170;
  wire [3:0] n171;
  wire n172;
  wire n173;
  wire [3:0] n176;
  wire [3:0] n177;
  wire [3:0] n178;
  wire n181;
  wire n183;
  wire n184;
  wire n186;
  wire n188;
  wire n189;
  wire n191;
  wire n192;
  wire n194;
  wire n195;
  wire n197;
  wire n199;
  wire n200;
  wire n201;
  wire n203;
  wire n205;
  wire n206;
  wire n207;
  wire n210;
  wire n212;
  wire n213;
  wire n216;
  wire n218;
  wire n219;
  wire n222;
  wire n224;
  wire n225;
  wire [5:0] n331;
  wire [9:0] n334;
  wire [15:0] n335;
  wire [4:0] n366;
  wire n367;
  wire n368;
  wire [9:0] n370;
  wire n382;
  wire n383;
  wire n384;
  wire n385;
  wire [3:0] n388;
  wire n389;
  wire n390;
  wire [3:0] n393;
  wire [3:0] n394;
  wire n395;
  wire n396;
  wire [3:0] n399;
  wire [3:0] n400;
  wire [3:0] n401;
  wire [5:0] n506;
  wire [9:0] n509;
  wire [15:0] n510;
  wire [4:0] n541;
  wire n542;
  wire n543;
  wire [9:0] n545;
  wire n557;
  wire n558;
  wire n559;
  wire n560;
  wire [3:0] n563;
  wire n564;
  wire n565;
  wire [3:0] n568;
  wire [3:0] n569;
  wire n570;
  wire n571;
  wire [3:0] n574;
  wire [3:0] n575;
  wire [3:0] n576;
  wire [9:0] n585;
  wire n599;
  wire n601;
  wire n602;
  wire n605;
  wire n607;
  wire n608;
  wire n611;
  wire n612;
  wire [3:0] n613;
  wire n615;
  wire n617;
  wire n618;
  wire n620;
  wire n621;
  wire n623;
  wire n624;
  wire [2:0] n626;
  reg n627;
  reg [3:0] n631;
  reg n635;
  wire [4:0] n638;
  wire [10:0] n639;
  localparam [13:0] n640 = 14'b00000000000000;
  wire n641;
  wire [1:0] n642;
  wire [9:0] n651;
  wire n665;
  wire n667;
  wire n668;
  wire n671;
  wire n673;
  wire n674;
  wire n677;
  wire n678;
  wire [3:0] n679;
  wire n681;
  wire n683;
  wire n684;
  wire n686;
  wire n687;
  wire n689;
  wire n690;
  wire [2:0] n692;
  reg n693;
  reg [3:0] n697;
  reg n701;
  wire [4:0] n704;
  wire [10:0] n705;
  localparam [13:0] n706 = 14'b00000000000000;
  wire n707;
  wire [1:0] n708;
  wire n709;
  wire [5:0] n710;
  wire [5:0] n711;
  wire [5:0] n712;
  wire n714;
  wire n715;
  wire [5:0] n716;
  wire [13:0] n717;
  wire [13:0] n718;
  wire n719;
  wire n721;
  wire [5:0] n722;
  wire [30:0] n724;
  wire [13:0] n725;
  wire [13:0] n726;
  wire [13:0] n727;
  wire n728;
  wire [5:0] n729;
  wire [30:0] n732;
  wire [3:0] n738;
  wire [13:0] n740;
  wire [31:0] n743;
  wire n745;
  wire [13:0] n746;
  wire n747;
  wire n748;
  wire n749;
  wire [31:0] n750;
  wire n752;
  wire [13:0] n753;
  wire n754;
  wire n755;
  wire n756;
  wire [31:0] n757;
  wire n759;
  wire [13:0] n760;
  wire n761;
  wire n762;
  wire n763;
  wire [31:0] n764;
  wire n766;
  wire [13:0] n767;
  wire n768;
  wire n769;
  wire n770;
  wire [31:0] n771;
  wire n773;
  wire [13:0] n774;
  wire n775;
  wire n776;
  wire n777;
  wire [31:0] n778;
  wire n780;
  wire [13:0] n781;
  wire n782;
  wire n783;
  wire n784;
  wire [31:0] n785;
  wire n787;
  wire [13:0] n788;
  wire n789;
  wire n790;
  wire n791;
  wire [31:0] n792;
  wire n794;
  wire [13:0] n795;
  wire n796;
  wire n797;
  wire n798;
  wire [31:0] n799;
  wire n801;
  wire [13:0] n802;
  wire n803;
  wire n804;
  wire n805;
  wire [31:0] n806;
  wire n808;
  wire [13:0] n809;
  wire n810;
  wire n811;
  wire n812;
  wire [31:0] n813;
  wire n815;
  wire [13:0] n816;
  wire n817;
  wire n818;
  wire n819;
  wire [31:0] n820;
  wire n822;
  wire [13:0] n823;
  wire n824;
  wire n825;
  wire n826;
  wire [31:0] n827;
  wire n829;
  wire [13:0] n830;
  wire n831;
  wire n832;
  wire n833;
  wire [31:0] n834;
  wire n836;
  wire [13:0] n837;
  wire n838;
  wire n839;
  wire n840;
  wire n842;
  wire n843;
  wire [5:0] n844;
  wire [13:0] n845;
  wire [13:0] n846;
  wire n847;
  wire [13:0] n848;
  wire [13:0] n849;
  wire [13:0] n850;
  wire [13:0] n851;
  wire [13:0] n852;
  wire [13:0] n853;
  wire n856;
  wire n858;
  wire n859;
  wire [5:0] n860;
  wire [13:0] n861;
  wire [13:0] n862;
  wire n863;
  wire n865;
  wire [30:0] n867;
  wire [13:0] n868;
  wire [13:0] n869;
  wire [13:0] n870;
  wire n871;
  wire [5:0] n872;
  wire [30:0] n875;
  wire [3:0] n881;
  wire [13:0] n883;
  wire [31:0] n886;
  wire n888;
  wire [13:0] n889;
  wire n890;
  wire n891;
  wire n892;
  wire [31:0] n893;
  wire n895;
  wire [13:0] n896;
  wire n897;
  wire n898;
  wire n899;
  wire [31:0] n900;
  wire n902;
  wire [13:0] n903;
  wire n904;
  wire n905;
  wire n906;
  wire [31:0] n907;
  wire n909;
  wire [13:0] n910;
  wire n911;
  wire n912;
  wire n913;
  wire [31:0] n914;
  wire n916;
  wire [13:0] n917;
  wire n918;
  wire n919;
  wire n920;
  wire [31:0] n921;
  wire n923;
  wire [13:0] n924;
  wire n925;
  wire n926;
  wire n927;
  wire [31:0] n928;
  wire n930;
  wire [13:0] n931;
  wire n932;
  wire n933;
  wire n934;
  wire [31:0] n935;
  wire n937;
  wire [13:0] n938;
  wire n939;
  wire n940;
  wire n941;
  wire [31:0] n942;
  wire n944;
  wire [13:0] n945;
  wire n946;
  wire n947;
  wire n948;
  wire [31:0] n949;
  wire n951;
  wire [13:0] n952;
  wire n953;
  wire n954;
  wire n955;
  wire [31:0] n956;
  wire n958;
  wire [13:0] n959;
  wire n960;
  wire n961;
  wire n962;
  wire [31:0] n963;
  wire n965;
  wire [13:0] n966;
  wire n967;
  wire n968;
  wire n969;
  wire [31:0] n970;
  wire n972;
  wire [13:0] n973;
  wire n974;
  wire n975;
  wire n976;
  wire [31:0] n977;
  wire n979;
  wire [13:0] n980;
  wire n981;
  wire n982;
  wire n983;
  wire [13:0] n985;
  wire [13:0] n987;
  wire [5:0] n989;
  wire n992;
  wire n994;
  wire [13:0] n995;
  wire [13:0] n997;
  wire [5:0] n998;
  wire n1000;
  wire n1001;
  wire [13:0] n1002;
  wire [13:0] n1003;
  wire [5:0] n1004;
  wire n1005;
  wire n1007;
  wire [13:0] n1008;
  wire [13:0] n1009;
  wire [5:0] n1010;
  wire n1013;
  wire n1014;
  wire [13:0] n1015;
  wire [13:0] n1017;
  wire [5:0] n1018;
  wire n1021;
  wire n1022;
  wire n1023;
  wire n1024;
  wire [12:0] n1025;
  wire n1026;
  wire n1027;
  wire n1028;
  wire [13:0] n1029;
  wire [13:0] n1030;
  wire n1031;
  wire [13:0] n1032;
  wire [13:0] n1033;
  wire n1034;
  wire n1035;
  wire n1036;
  wire [13:0] n1037;
  wire n1038;
  wire n1039;
  wire n1040;
  wire n1042;
  wire n1062;
  wire n1063;
  wire [4:0] n1065;
  wire n1066;
  wire n1067;
  wire [4:0] n1069;
  wire n1070;
  wire n1071;
  wire [4:0] n1073;
  wire n1074;
  wire n1075;
  wire [4:0] n1077;
  wire n1078;
  wire n1079;
  wire [4:0] n1081;
  wire n1082;
  wire n1083;
  wire [4:0] n1085;
  wire n1086;
  wire n1087;
  wire [4:0] n1089;
  wire n1090;
  wire n1091;
  wire [4:0] n1093;
  wire n1094;
  wire n1095;
  wire [4:0] n1097;
  wire n1098;
  wire n1099;
  wire [4:0] n1101;
  wire n1102;
  wire n1103;
  wire [4:0] n1105;
  wire n1106;
  wire n1107;
  wire [4:0] n1109;
  wire n1110;
  wire n1111;
  wire [4:0] n1113;
  wire n1114;
  wire n1115;
  wire [4:0] n1117;
  wire [31:0] n1118;
  wire [31:0] n1120;
  wire [31:0] n1122;
  wire [6:0] n1124;
  wire [6:0] n1125;
  wire [6:0] n1126;
  wire n1128;
  wire n1129;
  wire n1131;
  wire n1133;
  wire n1137;
  wire n1139;
  wire n1141;
  wire [5:0] n1144;
  wire [31:0] n1145;
  wire [31:0] n1146;
  wire [6:0] n1148;
  wire [31:0] n1149;
  wire n1152;
  wire n1155;
  wire n1158;
  wire n1159;
  wire n1160;
  wire n1162;
  wire n1164;
  wire [6:0] n1165;
  wire [31:0] n1166;
  wire n1168;
  wire n1171;
  wire [13:0] n1175;
  wire [31:0] n1176;
  wire [13:0] n1177;
  wire n1178;
  wire [13:0] n1179;
  wire [9:0] n1295;
  wire n1300;
  wire [6:0] n1302;
  wire [9:0] n1304;
  wire [9:0] n1306;
  wire [6:0] n1307;
  wire [9:0] n1308;
  wire [9:0] n1309;
  wire n1310;
  wire n1312;
  wire n1313;
  wire [3:0] n1314;
  wire [4:0] n1315;
  wire [14:0] n1325;
  wire [14:0] n1327;
  wire n1330;
  wire [15:0] n1347;
  wire [15:0] n1349;
  wire [14:0] n1357;
  wire [15:0] n1358;
  wire [15:0] n1362;
  wire [15:0] n1401;
  wire [15:0] n1437;
  wire [15:0] n1473;
  wire [15:0] n1509;
  wire [95:0] n1560;
  wire [111:0] n1561;
  wire [15:0] n1564;
  reg [111:0] n1576;
  wire [15:0] n1578;
  wire n1579;
  wire [15:0] n1581;
  wire n1582;
  assign y = n1564; //(module output)
  /*# ../src/fadd16.vhd:30:10 */
  assign res = n1509; // (signal)
  /*# ../src/fadd16.vhd:31:10 */
  always @*
    ffy = n1576; // (isignal)
  initial
    ffy = 112'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n76 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n77 = |(n76);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n78 = ~n77;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n80 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n92 = |(n80);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n93 = ~n92;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n94 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n95 = ~n94;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n98 = n95 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n99 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n100 = ~n99;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n103 = n100 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n104 = n93 ? n98 : n103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n105 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n106 = ~n105;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n109 = n106 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n110 = n78 ? n104 : n109;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n111 = 1'b0 ? 4'b1010 : n110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n143 = b[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n144 = |(n143);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n145 = ~n144;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n147 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n159 = |(n147);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n160 = ~n159;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n161 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n162 = ~n161;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n165 = n162 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n166 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n167 = ~n166;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n170 = n167 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n171 = n160 ? n165 : n170;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n172 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n173 = ~n172;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n176 = n173 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n177 = n145 ? n171 : n176;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n178 = 1'b0 ? 4'b1010 : n177;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:17 */
  assign n181 = n111 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:34 */
  assign n183 = n178 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:23 */
  assign n184 = n181 | n183;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:20 */
  assign n186 = n111 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:37 */
  assign n188 = n111 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:26 */
  assign n189 = n186 | n188;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:20 */
  assign n191 = n178 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:49 */
  assign n192 = n189 | n191;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:37 */
  assign n194 = n178 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:26 */
  assign n195 = n192 | n194;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:19 */
  assign n197 = n111 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:41 */
  assign n199 = n178 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:29 */
  assign n200 = n199 & n197;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:7 */
  assign n201 = n195 | n200;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:19 */
  assign n203 = n111 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:41 */
  assign n205 = n178 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:29 */
  assign n206 = n205 & n203;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:7 */
  assign n207 = n201 | n206;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:20 */
  assign n210 = n111 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:41 */
  assign n212 = n178 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:30 */
  assign n213 = n210 | n212;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:20 */
  assign n216 = n111 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:41 */
  assign n218 = n178 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:30 */
  assign n219 = n216 | n218;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:20 */
  assign n222 = n111 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:43 */
  assign n224 = n178 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:31 */
  assign n225 = n224 & n222;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n331 = a[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n334 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n335 = {n331, n334};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n366 = n335[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n367 = |(n366);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n368 = ~n367;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n370 = n335[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n382 = |(n370);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n383 = ~n382;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n384 = n335[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n385 = ~n384;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n388 = n385 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n389 = n335[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n390 = ~n389;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n393 = n390 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n394 = n383 ? n388 : n393;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n395 = n335[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n396 = ~n395;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n399 = n396 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n400 = n368 ? n394 : n399;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n401 = 1'b0 ? 4'b1010 : n400;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n506 = b[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n509 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n510 = {n506, n509};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n541 = n510[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n542 = |(n541);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n543 = ~n542;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n545 = n510[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n557 = |(n545);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n558 = ~n557;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n559 = n510[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n560 = ~n559;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n563 = n560 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n564 = n510[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n565 = ~n564;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n568 = n565 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n569 = n558 ? n563 : n568;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n570 = n510[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n571 = ~n570;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n574 = n571 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n575 = n543 ? n569 : n574;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n576 = 1'b0 ? 4'b1010 : n575;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n585 = n335[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n599 = n401 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n601 = n401 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n602 = n599 | n601;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n605 = n401 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n607 = n401 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n608 = n605 | n607;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n611 = n335[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n612 = ~n611;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n613 = n335[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n615 = n401 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n617 = n401 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n618 = n615 | n617;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n620 = n401 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n621 = n618 | n620;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n623 = n401 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n624 = n621 | n623;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n626 = {n624, n608, n602};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n626)
      3'b100: n627 = 1'b1;
      3'b010: n627 = 1'b0;
      3'b001: n627 = 1'b0;
      default: n627 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n626)
      3'b100: n631 = n613;
      3'b010: n631 = 4'b0001;
      3'b001: n631 = 4'b0001;
      default: n631 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n626)
      3'b100: n635 = n612;
      3'b010: n635 = 1'b1;
      3'b001: n635 = 1'b1;
      default: n635 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n638 = {n635, n631};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n639 = {n627, n585};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n641 = n640[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n642 = n640[1:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n651 = n510[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n665 = n576 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n667 = n576 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n668 = n665 | n667;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n671 = n576 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n673 = n576 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n674 = n671 | n673;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n677 = n510[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n678 = ~n677;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n679 = n510[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n681 = n576 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n683 = n576 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n684 = n681 | n683;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n686 = n576 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n687 = n684 | n686;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n689 = n576 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n690 = n687 | n689;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n692 = {n690, n674, n668};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n692)
      3'b100: n693 = 1'b1;
      3'b010: n693 = 1'b0;
      3'b001: n693 = 1'b0;
      default: n693 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n692)
      3'b100: n697 = n679;
      3'b010: n697 = 4'b0001;
      3'b001: n697 = 4'b0001;
      default: n697 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n692)
      3'b100: n701 = n678;
      3'b010: n701 = 1'b1;
      3'b001: n701 = 1'b1;
      default: n701 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n704 = {n701, n697};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n705 = {n693, n651};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n707 = n706[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n708 = n706[1:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:24 */
  assign n709 = n638[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:43 */
  assign n710 = {n709, n638};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:53 */
  assign n711 = {{1{n704[4]}}, n704}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:784:53 */
  assign n712 = n710 - n711;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:17 */
  assign n714 = $signed(n712) < $signed(6'b110011);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:786:28 */
  assign n715 = n704[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:786:47 */
  assign n716 = {n715, n704};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n717 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n718 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:790:22 */
  assign n719 = |(n718);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:20 */
  assign n721 = $signed(n712) < $signed(6'b000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:792:22 */
  assign n722 = -n712;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:793:43 */
  assign n724 = {{25{n722[5]}}, n722}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n725 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:793:22 */
  assign n726 = n725 >> n724;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n727 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:795:28 */
  assign n728 = n704[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:795:47 */
  assign n729 = {n728, n704};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:798:42 */
  assign n732 = {{25{n722[5]}}, n722}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n738 = n722[3:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n740 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n743 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n745 = $signed(32'b00000000000000000000000000001101) < $signed(n743);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n746 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n747 = n746[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n748 = n747 | n1579;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n749 = n745 ? n748 : n1579;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n750 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n752 = $signed(32'b00000000000000000000000000001100) < $signed(n750);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n753 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n754 = n753[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n755 = n754 | n749;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n756 = n752 ? n755 : n749;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n757 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n759 = $signed(32'b00000000000000000000000000001011) < $signed(n757);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n760 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n761 = n760[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n762 = n761 | n756;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n763 = n759 ? n762 : n756;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n764 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n766 = $signed(32'b00000000000000000000000000001010) < $signed(n764);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n767 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n768 = n767[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n769 = n768 | n763;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n770 = n766 ? n769 : n763;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n771 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n773 = $signed(32'b00000000000000000000000000001001) < $signed(n771);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n774 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n775 = n774[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n776 = n775 | n770;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n777 = n773 ? n776 : n770;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n778 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n780 = $signed(32'b00000000000000000000000000001000) < $signed(n778);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n781 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n782 = n781[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n783 = n782 | n777;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n784 = n780 ? n783 : n777;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n785 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n787 = $signed(32'b00000000000000000000000000000111) < $signed(n785);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n788 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n789 = n788[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n790 = n789 | n784;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n791 = n787 ? n790 : n784;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n792 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n794 = $signed(32'b00000000000000000000000000000110) < $signed(n792);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n795 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n796 = n795[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n797 = n796 | n791;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n798 = n794 ? n797 : n791;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n799 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n801 = $signed(32'b00000000000000000000000000000101) < $signed(n799);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n802 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n803 = n802[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n804 = n803 | n798;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n805 = n801 ? n804 : n798;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n806 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n808 = $signed(32'b00000000000000000000000000000100) < $signed(n806);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n809 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n810 = n809[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n811 = n810 | n805;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n812 = n808 ? n811 : n805;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n813 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n815 = $signed(32'b00000000000000000000000000000011) < $signed(n813);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n816 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n817 = n816[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n818 = n817 | n812;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n819 = n815 ? n818 : n812;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n820 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n822 = $signed(32'b00000000000000000000000000000010) < $signed(n820);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n823 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n824 = n823[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n825 = n824 | n819;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n826 = n822 ? n825 : n819;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n827 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n829 = $signed(32'b00000000000000000000000000000001) < $signed(n827);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n830 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n831 = n830[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n832 = n831 | n826;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n833 = n829 ? n832 : n826;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n834 = {1'b0, n732};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n836 = $signed(32'b00000000000000000000000000000000) < $signed(n834);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n837 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n838 = n837[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n839 = n838 | n833;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n840 = n836 ? n839 : n833;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:20 */
  assign n842 = n712 == 6'b000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:800:25 */
  assign n843 = n638[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:800:44 */
  assign n844 = {n843, n638};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n845 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n846 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:19 */
  assign n847 = $unsigned(n845) > $unsigned(n846);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n848 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n849 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n850 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n851 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n852 = n847 ? n848 : n850;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n853 = n847 ? n849 : n851;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n856 = n847 ? 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:20 */
  assign n858 = $signed(n712) > $signed(6'b001101);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:812:28 */
  assign n859 = n638[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:812:47 */
  assign n860 = {n859, n638};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n861 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n862 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:816:22 */
  assign n863 = |(n862);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:20 */
  assign n865 = $signed(n712) > $signed(6'b000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:818:43 */
  assign n867 = {{25{n712[5]}}, n712}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n868 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:818:22 */
  assign n869 = n868 >> n867;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n870 = {n641, n639, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:820:28 */
  assign n871 = n638[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:820:47 */
  assign n872 = {n871, n638};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:823:42 */
  assign n875 = {{25{n712[5]}}, n712}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n881 = n712[3:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n883 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n886 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n888 = $signed(32'b00000000000000000000000000001101) < $signed(n886);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n889 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n890 = n889[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n891 = n890 | n1582;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n892 = n888 ? n891 : n1582;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n893 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n895 = $signed(32'b00000000000000000000000000001100) < $signed(n893);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n896 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n897 = n896[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n898 = n897 | n892;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n899 = n895 ? n898 : n892;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n900 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n902 = $signed(32'b00000000000000000000000000001011) < $signed(n900);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n903 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n904 = n903[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n905 = n904 | n899;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n906 = n902 ? n905 : n899;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n907 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n909 = $signed(32'b00000000000000000000000000001010) < $signed(n907);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n910 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n911 = n910[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n912 = n911 | n906;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n913 = n909 ? n912 : n906;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n914 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n916 = $signed(32'b00000000000000000000000000001001) < $signed(n914);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n917 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n918 = n917[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n919 = n918 | n913;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n920 = n916 ? n919 : n913;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n921 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n923 = $signed(32'b00000000000000000000000000001000) < $signed(n921);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n924 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n925 = n924[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n926 = n925 | n920;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n927 = n923 ? n926 : n920;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n928 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n930 = $signed(32'b00000000000000000000000000000111) < $signed(n928);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n931 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n932 = n931[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n933 = n932 | n927;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n934 = n930 ? n933 : n927;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n935 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n937 = $signed(32'b00000000000000000000000000000110) < $signed(n935);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n938 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n939 = n938[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n940 = n939 | n934;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n941 = n937 ? n940 : n934;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n942 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n944 = $signed(32'b00000000000000000000000000000101) < $signed(n942);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n945 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n946 = n945[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n947 = n946 | n941;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n948 = n944 ? n947 : n941;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n949 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n951 = $signed(32'b00000000000000000000000000000100) < $signed(n949);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n952 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n953 = n952[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n954 = n953 | n948;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n955 = n951 ? n954 : n948;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n956 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n958 = $signed(32'b00000000000000000000000000000011) < $signed(n956);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n959 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n960 = n959[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n961 = n960 | n955;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n962 = n958 ? n961 : n955;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n963 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n965 = $signed(32'b00000000000000000000000000000010) < $signed(n963);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n966 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n967 = n966[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n968 = n967 | n962;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n969 = n965 ? n968 : n962;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n970 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n972 = $signed(32'b00000000000000000000000000000001) < $signed(n970);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n973 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n974 = n973[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n975 = n974 | n969;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n976 = n972 ? n975 : n969;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n977 = {1'b0, n875};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n979 = $signed(32'b00000000000000000000000000000000) < $signed(n977);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n980 = {n707, n705, n708};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n981 = n980[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n982 = n981 | n976;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n983 = n979 ? n982 : n976;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n985 = n865 ? n870 : 14'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n987 = n865 ? n869 : 14'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n989 = n865 ? n872 : 6'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n992 = n865 ? 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n994 = n865 ? n983 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n995 = n858 ? n861 : n985;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n997 = n858 ? 14'b00000000000000 : n987;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n998 = n858 ? n860 : n989;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1000 = n858 ? 1'b1 : n992;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1001 = n858 ? n863 : n994;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1002 = n842 ? n852 : n995;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1003 = n842 ? n853 : n997;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1004 = n842 ? n844 : n998;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1005 = n842 ? n856 : n1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1007 = n842 ? 1'b0 : n1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1008 = n721 ? n727 : n1002;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1009 = n721 ? n726 : n1003;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1010 = n721 ? n729 : n1004;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1013 = n721 ? 1'b0 : n1005;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1014 = n721 ? n840 : n1007;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1015 = n714 ? n717 : n1008;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1017 = n714 ? 14'b00000000000000 : n1009;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1018 = n714 ? n716 : n1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1021 = n714 ? 1'b0 : n1013;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1022 = n714 ? n719 : n1014;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:826:28 */
  assign n1023 = n1017[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:826:32 */
  assign n1024 = n1023 | n1022;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1025 = n1017[13:1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:11 */
  assign n1026 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:23 */
  assign n1027 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:20 */
  assign n1028 = n1026 == n1027;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1029 = {n1025, n1024};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:828:26 */
  assign n1030 = n1015 + n1029;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:829:20 */
  assign n1031 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1032 = {n1025, n1024};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:831:26 */
  assign n1033 = n1015 - n1032;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:833:20 */
  assign n1034 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:835:20 */
  assign n1035 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:832:9 */
  assign n1036 = n1021 ? n1034 : n1035;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7 */
  assign n1037 = n1028 ? n1030 : n1033;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7 */
  assign n1038 = n1028 ? n1031 : n1036;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:10 */
  assign n1039 = |(n1037);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:22 */
  assign n1040 = ~n1039;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:7 */
  assign n1042 = n1040 ? 1'b0 : n1038;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1062 = n1037[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1063 = n1062 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1065 = n1063 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1066 = n1037[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1067 = n1066 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1069 = n1067 ? 5'b00001 : n1065;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1070 = n1037[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1071 = n1070 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1073 = n1071 ? 5'b00010 : n1069;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1074 = n1037[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1075 = n1074 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1077 = n1075 ? 5'b00011 : n1073;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1078 = n1037[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1079 = n1078 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1081 = n1079 ? 5'b00100 : n1077;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1082 = n1037[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1083 = n1082 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1085 = n1083 ? 5'b00101 : n1081;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1086 = n1037[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1087 = n1086 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1089 = n1087 ? 5'b00110 : n1085;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1090 = n1037[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1091 = n1090 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1093 = n1091 ? 5'b00111 : n1089;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1094 = n1037[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1095 = n1094 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1097 = n1095 ? 5'b01000 : n1093;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1098 = n1037[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1099 = n1098 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1101 = n1099 ? 5'b01001 : n1097;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1102 = n1037[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1103 = n1102 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1105 = n1103 ? 5'b01010 : n1101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1106 = n1037[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1107 = n1106 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1109 = n1107 ? 5'b01011 : n1105;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1110 = n1037[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1111 = n1110 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1113 = n1111 ? 5'b01100 : n1109;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1114 = n1037[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1115 = n1114 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1117 = n1115 ? 5'b01101 : n1113;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1118 = {{27{n1117[4]}}, n1117}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n1120 = n1118 - 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n1122 = n1120 - 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:12 */
  assign n1124 = {{1{n1018[5]}}, n1018}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1125 = n1122[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1126 = n1124 + n1125;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n1128 = |(n1037);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n1129 = ~n1128;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n1131 = $signed(n1126) <= $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n1133 = 1'b1 & n1131;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n1137 = n1133 | 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n1139 = $signed(n1126) >= $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n1141 = 1'b1 & n1139;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n1144 = n1018 + 6'b001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n1145 = {{26{n1144[5]}}, n1144}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n1146 = -n1145;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1148 = n1159 ? 7'b1110000 : n1126;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1149 = n1160 ? n1146 : n1122;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n1152 = n1141 ? 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n1155 = $signed(n1126) > $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n1158 = n1155 ? 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1159 = n1141 & n1137;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1160 = n1141 & n1137;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1162 = n1137 ? n1152 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1164 = n1137 ? 1'b0 : n1158;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1165 = n1129 ? n1126 : n1148;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1166 = n1129 ? n1122 : n1149;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1168 = n1129 ? 1'b1 : n1162;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1171 = n1129 ? 1'b0 : n1164;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1175 = n1037 >> n1166;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1176 = -n1166;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1177 = n1037 << n1176;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1178 = n1166[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1179 = n1178 ? n1177 : n1175;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1295 = n1179[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1300 = &(n1295);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1302 = n1165 + 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1304 = n1295 + 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1306 = n1300 ? 10'b0000000000 : n1304;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1307 = n1310 ? n1302 : n1165;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1308 = n1179[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1309 = 1'b0 ? n1306 : n1308;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1310 = n1300 & 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1312 = n1307[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1313 = ~n1312;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1314 = n1307[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1315 = {n1313, n1314};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1325 = {n1315, n1309};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1327 = n1171 ? 15'b111110000000000 : n1325;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1330 = n1171 ? 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1347 = {n1330, n1327};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1349 = n1168 ? 16'b0000000000000000 : n1347;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1357 = n1349[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1358 = {n1042, n1357};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:5 */
  assign n1362 = n225 ? 16'b1000000000000000 : n1358;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:5 */
  assign n1401 = n219 ? 16'b1111110000000000 : n1362;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:5 */
  assign n1437 = n213 ? 16'b0111110000000000 : n1401;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:5 */
  assign n1473 = n207 ? 16'b0111110000000001 : n1437;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:5 */
  assign n1509 = n184 ? 16'bX : n1473;
  /*# ../src/fadd16.vhd:35:13 */
  assign n1560 = ffy[95:0]; // extract
  /*# ../src/fadd16.vhd:35:37 */
  assign n1561 = {n1560, res};
  /*# ../src/fadd16.vhd:36:20 */
  assign n1564 = ffy[111:96]; // extract
  /*# ../src/fadd16.vhd:35:3 */
  always @(posedge clk)
    n1576 <= n1561;
  initial
    n1576 = 112'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1578 = {2'bX, n740};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1579 = n1578[n738 * 1 +: 1]; //(Bmux)
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1581 = {2'bX, n883};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1582 = n1581[n881 * 1 +: 1]; //(Bmux)
endmodule

