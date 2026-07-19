module fmul16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  reg [31:0] ffa;
  reg [31:0] ffb;
  reg [15:0] res;
  reg [47:0] ffy;
  wire [15:0] n8;
  wire [31:0] n16;
  wire [15:0] n17;
  wire [31:0] n25;
  wire [31:0] n26;
  wire [47:0] n27;
  wire [4:0] n90;
  wire n91;
  wire n92;
  wire [9:0] n94;
  wire n106;
  wire n107;
  wire n108;
  wire n109;
  wire [3:0] n112;
  wire n113;
  wire n114;
  wire [3:0] n117;
  wire [3:0] n118;
  wire n119;
  wire n120;
  wire [3:0] n123;
  wire [3:0] n124;
  wire [3:0] n125;
  wire [4:0] n157;
  wire n158;
  wire n159;
  wire [9:0] n161;
  wire n173;
  wire n174;
  wire n175;
  wire n176;
  wire [3:0] n179;
  wire n180;
  wire n181;
  wire [3:0] n184;
  wire [3:0] n185;
  wire n186;
  wire n187;
  wire [3:0] n190;
  wire [3:0] n191;
  wire [3:0] n192;
  wire n195;
  wire n197;
  wire n198;
  wire n200;
  wire n202;
  wire n203;
  wire n205;
  wire n206;
  wire n208;
  wire n209;
  wire n212;
  wire n214;
  wire n215;
  wire n217;
  wire n219;
  wire n220;
  wire n221;
  wire n223;
  wire n225;
  wire n226;
  wire n228;
  wire n230;
  wire n231;
  wire n232;
  wire n233;
  wire n236;
  wire n238;
  wire n239;
  wire n241;
  wire n242;
  wire n244;
  wire n245;
  wire n247;
  wire n248;
  wire n249;
  localparam [15:0] n250 = 16'b0111110000000000;
  wire [14:0] n251;
  wire n252;
  wire n253;
  wire n254;
  wire [5:0] n359;
  wire [9:0] n362;
  wire [15:0] n363;
  wire [4:0] n394;
  wire n395;
  wire n396;
  wire [9:0] n398;
  wire n410;
  wire n411;
  wire n412;
  wire n413;
  wire [3:0] n416;
  wire n417;
  wire n418;
  wire [3:0] n421;
  wire [3:0] n422;
  wire n423;
  wire n424;
  wire [3:0] n427;
  wire [3:0] n428;
  wire [3:0] n429;
  wire [5:0] n534;
  wire [9:0] n537;
  wire [15:0] n538;
  wire [4:0] n569;
  wire n570;
  wire n571;
  wire [9:0] n573;
  wire n585;
  wire n586;
  wire n587;
  wire n588;
  wire [3:0] n591;
  wire n592;
  wire n593;
  wire [3:0] n596;
  wire [3:0] n597;
  wire n598;
  wire n599;
  wire [3:0] n602;
  wire [3:0] n603;
  wire [3:0] n604;
  wire [9:0] n613;
  wire n627;
  wire n629;
  wire n630;
  wire n633;
  wire n635;
  wire n636;
  wire n639;
  wire n640;
  wire [3:0] n641;
  wire n643;
  wire n645;
  wire n646;
  wire n648;
  wire n649;
  wire n651;
  wire n652;
  wire [2:0] n654;
  reg n655;
  reg [3:0] n659;
  reg n663;
  wire [4:0] n666;
  wire [10:0] n667;
  wire [9:0] n676;
  wire n690;
  wire n692;
  wire n693;
  wire n696;
  wire n698;
  wire n699;
  wire n702;
  wire n703;
  wire [3:0] n704;
  wire n706;
  wire n708;
  wire n709;
  wire n711;
  wire n712;
  wire n714;
  wire n715;
  wire [2:0] n717;
  reg n718;
  reg [3:0] n722;
  reg n726;
  wire [4:0] n729;
  wire [10:0] n730;
  wire n732;
  wire n734;
  wire n735;
  wire n738;
  wire n739;
  wire [4:0] n741;
  wire n742;
  wire n743;
  wire [4:0] n745;
  wire n746;
  wire n747;
  wire [4:0] n749;
  wire n750;
  wire n751;
  wire [4:0] n753;
  wire n754;
  wire n755;
  wire [4:0] n757;
  wire n758;
  wire n759;
  wire [4:0] n761;
  wire n762;
  wire n763;
  wire [4:0] n765;
  wire n766;
  wire n767;
  wire [4:0] n769;
  wire n770;
  wire n771;
  wire [4:0] n773;
  wire n774;
  wire n775;
  wire [4:0] n777;
  wire n778;
  wire n779;
  wire [4:0] n781;
  wire [31:0] n782;
  wire [31:0] n784;
  wire [30:0] n785;
  wire [10:0] n786;
  wire n788;
  wire n790;
  wire n791;
  wire n794;
  wire n795;
  wire [4:0] n797;
  wire n798;
  wire n799;
  wire [4:0] n801;
  wire n802;
  wire n803;
  wire [4:0] n805;
  wire n806;
  wire n807;
  wire [4:0] n809;
  wire n810;
  wire n811;
  wire [4:0] n813;
  wire n814;
  wire n815;
  wire [4:0] n817;
  wire n818;
  wire n819;
  wire [4:0] n821;
  wire n822;
  wire n823;
  wire [4:0] n825;
  wire n826;
  wire n827;
  wire [4:0] n829;
  wire n830;
  wire n831;
  wire [4:0] n833;
  wire n834;
  wire n835;
  wire [4:0] n837;
  wire [31:0] n838;
  wire [31:0] n840;
  wire [30:0] n841;
  wire [10:0] n842;
  wire [10:0] n843;
  wire [31:0] n845;
  wire [10:0] n846;
  wire [10:0] n847;
  wire [31:0] n848;
  wire [6:0] n849;
  wire [6:0] n850;
  wire [6:0] n851;
  wire [6:0] n852;
  wire [6:0] n853;
  wire [6:0] n855;
  wire [21:0] n856;
  wire [21:0] n857;
  wire [21:0] n858;
  wire [13:0] n859;
  wire n881;
  wire n882;
  wire [4:0] n884;
  wire n885;
  wire n886;
  wire [4:0] n888;
  wire n889;
  wire n890;
  wire [4:0] n892;
  wire n893;
  wire n894;
  wire [4:0] n896;
  wire n897;
  wire n898;
  wire [4:0] n900;
  wire n901;
  wire n902;
  wire [4:0] n904;
  wire n905;
  wire n906;
  wire [4:0] n908;
  wire n909;
  wire n910;
  wire [4:0] n912;
  wire n913;
  wire n914;
  wire [4:0] n916;
  wire n917;
  wire n918;
  wire [4:0] n920;
  wire n921;
  wire n922;
  wire [4:0] n924;
  wire n925;
  wire n926;
  wire [4:0] n928;
  wire n929;
  wire n930;
  wire [4:0] n932;
  wire n933;
  wire n934;
  wire [4:0] n936;
  wire [31:0] n937;
  wire [31:0] n939;
  wire [31:0] n941;
  wire [6:0] n943;
  wire [6:0] n944;
  wire n946;
  wire n947;
  wire n949;
  wire n951;
  wire n955;
  wire n957;
  wire n959;
  wire [6:0] n962;
  wire [31:0] n963;
  wire [31:0] n964;
  wire [6:0] n966;
  wire [31:0] n967;
  wire n970;
  wire n973;
  wire n976;
  wire n977;
  wire n978;
  wire n980;
  wire n982;
  wire [6:0] n983;
  wire [31:0] n984;
  wire n986;
  wire n989;
  wire [13:0] n993;
  wire [31:0] n994;
  wire [13:0] n995;
  wire n996;
  wire [13:0] n997;
  wire [9:0] n1113;
  wire n1118;
  wire [6:0] n1120;
  wire [9:0] n1122;
  wire [9:0] n1124;
  wire [6:0] n1125;
  wire [9:0] n1126;
  wire [9:0] n1127;
  wire n1128;
  wire n1130;
  wire n1131;
  wire [3:0] n1132;
  wire [4:0] n1133;
  wire [14:0] n1143;
  wire [14:0] n1145;
  wire n1148;
  wire [15:0] n1165;
  wire [15:0] n1167;
  wire [14:0] n1175;
  wire [15:0] n1176;
  wire [15:0] n1179;
  wire [15:0] n1180;
  wire [15:0] n1207;
  wire [15:0] n1235;
  wire [15:0] n1263;
  wire [15:0] n1302;
  reg [31:0] n1314;
  reg [31:0] n1315;
  reg [47:0] n1316;
  assign y = n1302; //(module output)
  /*# ../src/fmul16.vhd:31:10 */
  always @*
    ffa = n1314; // (isignal)
  initial
    ffa = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:32:10 */
  always @*
    ffb = n1315; // (isignal)
  initial
    ffb = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:34:10 */
  always @*
    res = n1263; // (isignal)
  initial
    res = 16'b0000000000000000;
  /*# ../src/fmul16.vhd:36:10 */
  always @*
    ffy = n1316; // (isignal)
  initial
    ffy = 48'b000000000000000000000000000000000000000000000000;
  /*# ../src/fmul16.vhd:43:17 */
  assign n8 = ffa[15:0]; // extract
  /*# ../src/fmul16.vhd:43:41 */
  assign n16 = {n8, a};
  /*# ../src/fmul16.vhd:44:17 */
  assign n17 = ffb[15:0]; // extract
  /*# ../src/fmul16.vhd:44:41 */
  assign n25 = {n17, b};
  /*# ../src/fmul16.vhd:46:17 */
  assign n26 = ffy[31:0]; // extract
  /*# ../src/fmul16.vhd:46:41 */
  assign n27 = {n26, res};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n90 = ffa[30:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n91 = |(n90);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n92 = ~n91;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n94 = ffa[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n106 = |(n94);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n107 = ~n106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n108 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n109 = ~n108;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n112 = n109 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n113 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n114 = ~n113;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n117 = n114 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n118 = n107 ? n112 : n117;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n119 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n120 = ~n119;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n123 = n120 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n124 = n92 ? n118 : n123;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n125 = 1'b0 ? 4'b1010 : n124;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n157 = ffb[30:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n158 = |(n157);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n159 = ~n158;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n161 = ffb[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n173 = |(n161);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n174 = ~n173;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n175 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n176 = ~n175;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n179 = n176 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n180 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n181 = ~n180;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n184 = n181 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n185 = n174 ? n179 : n184;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n186 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n187 = ~n186;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n190 = n187 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n191 = n159 ? n185 : n190;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n192 = 1'b0 ? 4'b1010 : n191;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:17 */
  assign n195 = n125 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:34 */
  assign n197 = n192 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:23 */
  assign n198 = n195 | n197;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:21 */
  assign n200 = n125 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:38 */
  assign n202 = n125 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:27 */
  assign n203 = n200 | n202;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:21 */
  assign n205 = n192 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:50 */
  assign n206 = n203 | n205;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:38 */
  assign n208 = n192 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:27 */
  assign n209 = n206 | n208;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:22 */
  assign n212 = n125 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:43 */
  assign n214 = n125 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:32 */
  assign n215 = n212 | n214;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:22 */
  assign n217 = n192 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:44 */
  assign n219 = n192 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:33 */
  assign n220 = n217 | n219;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:54 */
  assign n221 = n220 & n215;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:22 */
  assign n223 = n192 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:43 */
  assign n225 = n192 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:32 */
  assign n226 = n223 | n225;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:22 */
  assign n228 = n125 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:44 */
  assign n230 = n125 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:33 */
  assign n231 = n228 | n230;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:54 */
  assign n232 = n231 & n226;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:57 */
  assign n233 = n221 | n232;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:20 */
  assign n236 = n125 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:41 */
  assign n238 = n192 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:30 */
  assign n239 = n236 | n238;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:23 */
  assign n241 = n125 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:12 */
  assign n242 = n239 | n241;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:44 */
  assign n244 = n192 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:33 */
  assign n245 = n242 | n244;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:19 */
  assign n247 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:33 */
  assign n248 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:28 */
  assign n249 = n247 ^ n248;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:888:14 */
  assign n251 = n250[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:19 */
  assign n252 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:33 */
  assign n253 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:28 */
  assign n254 = n252 ^ n253;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n359 = ffa[31:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n362 = ffa[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n363 = {n359, n362};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n394 = n363[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n395 = |(n394);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n396 = ~n395;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n398 = n363[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n410 = |(n398);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n411 = ~n410;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n412 = n363[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n413 = ~n412;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n416 = n413 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n417 = n363[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n418 = ~n417;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n421 = n418 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n422 = n411 ? n416 : n421;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n423 = n363[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n424 = ~n423;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n427 = n424 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n428 = n396 ? n422 : n427;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n429 = 1'b0 ? 4'b1010 : n428;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n534 = ffb[31:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n537 = ffb[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n538 = {n534, n537};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n569 = n538[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n570 = |(n569);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n571 = ~n570;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n573 = n538[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n585 = |(n573);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n586 = ~n585;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n587 = n538[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n588 = ~n587;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n591 = n588 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n592 = n538[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n593 = ~n592;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n596 = n593 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n597 = n586 ? n591 : n596;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n598 = n538[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n599 = ~n598;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n602 = n599 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n603 = n571 ? n597 : n602;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n604 = 1'b0 ? 4'b1010 : n603;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n613 = n363[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n627 = n429 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n629 = n429 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n630 = n627 | n629;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n633 = n429 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n635 = n429 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n636 = n633 | n635;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n639 = n363[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n640 = ~n639;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n641 = n363[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n643 = n429 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n645 = n429 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n646 = n643 | n645;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n648 = n429 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n649 = n646 | n648;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n651 = n429 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n652 = n649 | n651;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n654 = {n652, n636, n630};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n654)
      3'b100: n655 = 1'b1;
      3'b010: n655 = 1'b0;
      3'b001: n655 = 1'b0;
      default: n655 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n654)
      3'b100: n659 = n641;
      3'b010: n659 = 4'b0001;
      3'b001: n659 = 4'b0001;
      default: n659 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n654)
      3'b100: n663 = n640;
      3'b010: n663 = 1'b1;
      3'b001: n663 = 1'b1;
      default: n663 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n666 = {n663, n659};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n667 = {n655, n613};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n676 = n538[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n690 = n604 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n692 = n604 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n693 = n690 | n692;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n696 = n604 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n698 = n604 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n699 = n696 | n698;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n702 = n538[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n703 = ~n702;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n704 = n538[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n706 = n604 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n708 = n604 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n709 = n706 | n708;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n711 = n604 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n712 = n709 | n711;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n714 = n604 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n715 = n712 | n714;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n717 = {n715, n699, n693};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n717)
      3'b100: n718 = 1'b1;
      3'b010: n718 = 1'b0;
      3'b001: n718 = 1'b0;
      default: n718 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n717)
      3'b100: n722 = n704;
      3'b010: n722 = 4'b0001;
      3'b001: n722 = 4'b0001;
      default: n722 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n717)
      3'b100: n726 = n703;
      3'b010: n726 = 1'b1;
      3'b001: n726 = 1'b1;
      default: n726 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n729 = {n726, n722};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n730 = {n718, n676};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:19 */
  assign n732 = n604 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:45 */
  assign n734 = n604 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:34 */
  assign n735 = n732 | n734;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n738 = n730[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n739 = n738 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n741 = n739 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n742 = n730[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n743 = n742 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n745 = n743 ? 5'b00001 : n741;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n746 = n730[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n747 = n746 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n749 = n747 ? 5'b00010 : n745;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n750 = n730[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n751 = n750 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n753 = n751 ? 5'b00011 : n749;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n754 = n730[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n755 = n754 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n757 = n755 ? 5'b00100 : n753;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n758 = n730[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n759 = n758 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n761 = n759 ? 5'b00101 : n757;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n762 = n730[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n763 = n762 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n765 = n763 ? 5'b00110 : n761;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n766 = n730[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n767 = n766 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n769 = n767 ? 5'b00111 : n765;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n770 = n730[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n771 = n770 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n773 = n771 ? 5'b01000 : n769;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n774 = n730[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n775 = n774 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n777 = n775 ? 5'b01001 : n773;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n778 = n730[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n779 = n778 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n781 = n779 ? 5'b01010 : n777;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n782 = {{27{n781[4]}}, n781}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:34 */
  assign n784 = 32'b00000000000000000000000000001010 - n782;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:954:39 */
  assign n785 = n784[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:954:19 */
  assign n786 = n730 << n785;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:22 */
  assign n788 = n429 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:48 */
  assign n790 = n429 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:37 */
  assign n791 = n788 | n790;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n794 = n667[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n795 = n794 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n797 = n795 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n798 = n667[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n799 = n798 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n801 = n799 ? 5'b00001 : n797;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n802 = n667[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n803 = n802 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n805 = n803 ? 5'b00010 : n801;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n806 = n667[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n807 = n806 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n809 = n807 ? 5'b00011 : n805;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n810 = n667[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n811 = n810 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n813 = n811 ? 5'b00100 : n809;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n814 = n667[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n815 = n814 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n817 = n815 ? 5'b00101 : n813;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n818 = n667[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n819 = n818 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n821 = n819 ? 5'b00110 : n817;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n822 = n667[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n823 = n822 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n825 = n823 ? 5'b00111 : n821;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n826 = n667[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n827 = n826 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n829 = n827 ? 5'b01000 : n825;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n830 = n667[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n831 = n830 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n833 = n831 ? 5'b01001 : n829;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n834 = n667[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n835 = n834 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n837 = n835 ? 5'b01010 : n833;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n838 = {{27{n837[4]}}, n837}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:34 */
  assign n840 = 32'b00000000000000000000000000001010 - n838;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:957:39 */
  assign n841 = n840[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:957:19 */
  assign n842 = n667 << n841;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7 */
  assign n843 = n791 ? n842 : n667;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7 */
  assign n845 = n791 ? n840 : 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n846 = n735 ? n667 : n843;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n847 = n735 ? n786 : n730;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n848 = n735 ? n784 : n845;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:17 */
  assign n849 = {{2{n666[4]}}, n666}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48 */
  assign n850 = {{2{n729[4]}}, n729}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48 */
  assign n851 = n849 + n850;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57 */
  assign n852 = n848[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57 */
  assign n853 = n851 - n852;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:66 */
  assign n855 = n853 + 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n856 = {11'b0, n846};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n857 = {11'b0, n847};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n858 = n856 * n857; // umul
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:966:24 */
  assign n859 = n858[21:8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n881 = n858[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n882 = n881 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n884 = n882 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n885 = n858[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n886 = n885 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n888 = n886 ? 5'b00001 : n884;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n889 = n858[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n890 = n889 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n892 = n890 ? 5'b00010 : n888;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n893 = n858[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n894 = n893 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n896 = n894 ? 5'b00011 : n892;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n897 = n858[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n898 = n897 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n900 = n898 ? 5'b00100 : n896;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n901 = n858[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n902 = n901 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n904 = n902 ? 5'b00101 : n900;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n905 = n858[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n906 = n905 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n908 = n906 ? 5'b00110 : n904;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n909 = n858[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n910 = n909 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n912 = n910 ? 5'b00111 : n908;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n913 = n858[16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n914 = n913 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n916 = n914 ? 5'b01000 : n912;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n917 = n858[17]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n918 = n917 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n920 = n918 ? 5'b01001 : n916;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n921 = n858[18]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n922 = n921 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n924 = n922 ? 5'b01010 : n920;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n925 = n858[19]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n926 = n925 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n928 = n926 ? 5'b01011 : n924;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n929 = n858[20]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n930 = n929 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n932 = n930 ? 5'b01100 : n928;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n933 = n858[21]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n934 = n933 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n936 = n934 ? 5'b01101 : n932;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n937 = {{27{n936[4]}}, n936}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n939 = n937 - 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n941 = n939 - 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n943 = n941[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n944 = n855 + n943;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n946 = |(n859);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n947 = ~n946;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n949 = $signed(n944) <= $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n951 = 1'b1 & n949;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n955 = n951 | 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n957 = $signed(n944) >= $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n959 = 1'b1 & n957;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n962 = n855 + 7'b0001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n963 = {{25{n962[6]}}, n962}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n964 = -n963;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n966 = n977 ? 7'b1110000 : n944;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n967 = n978 ? n964 : n941;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n970 = n959 ? 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n973 = $signed(n944) > $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n976 = n973 ? 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n977 = n959 & n955;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n978 = n959 & n955;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n980 = n955 ? n970 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n982 = n955 ? 1'b0 : n976;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n983 = n947 ? n944 : n966;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n984 = n947 ? n941 : n967;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n986 = n947 ? 1'b1 : n980;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n989 = n947 ? 1'b0 : n982;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n993 = n859 >> n984;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n994 = -n984;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n995 = n859 << n994;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n996 = n984[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n997 = n996 ? n995 : n993;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1113 = n997[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1118 = &(n1113);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1120 = n983 + 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1122 = n1113 + 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1124 = n1118 ? 10'b0000000000 : n1122;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1125 = n1128 ? n1120 : n983;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1126 = n997[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1127 = 1'b0 ? n1124 : n1126;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1128 = n1118 & 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1130 = n1125[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1131 = ~n1130;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1132 = n1125[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1133 = {n1131, n1132};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1143 = {n1133, n1127};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1145 = n989 ? 15'b111110000000000 : n1143;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1148 = n989 ? 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1165 = {n1148, n1145};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1167 = n986 ? 16'b0000000000000000 : n1165;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1175 = n1167[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1176 = {n254, n1175};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5 */
  assign n1179 = {n249, n251};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5 */
  assign n1180 = n245 ? n1179 : n1176;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:5 */
  assign n1207 = n233 ? 16'b0111110000000001 : n1180;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:5 */
  assign n1235 = n209 ? 16'b0111110000000001 : n1207;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:5 */
  assign n1263 = n198 ? 16'bX : n1235;
  /*# ../src/fmul16.vhd:51:20 */
  assign n1302 = ffy[47:32]; // extract
  /*# ../src/fmul16.vhd:41:5 */
  always @(posedge clk)
    n1314 <= n16;
  initial
    n1314 = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:41:5 */
  always @(posedge clk)
    n1315 <= n25;
  initial
    n1315 = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:41:5 */
  always @(posedge clk)
    n1316 <= n27;
  initial
    n1316 = 48'b000000000000000000000000000000000000000000000000;
endmodule

