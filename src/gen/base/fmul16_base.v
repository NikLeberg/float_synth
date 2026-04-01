module fmul16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  reg [15:0] res;
  reg [47:0] ffy;
  wire [4:0] n73;
  wire n74;
  wire n75;
  wire [9:0] n77;
  wire n89;
  wire n90;
  wire n91;
  wire n92;
  wire [3:0] n95;
  wire n96;
  wire n97;
  wire [3:0] n100;
  wire [3:0] n101;
  wire n102;
  wire n103;
  wire [3:0] n106;
  wire [3:0] n107;
  wire [3:0] n108;
  wire [4:0] n140;
  wire n141;
  wire n142;
  wire [9:0] n144;
  wire n156;
  wire n157;
  wire n158;
  wire n159;
  wire [3:0] n162;
  wire n163;
  wire n164;
  wire [3:0] n167;
  wire [3:0] n168;
  wire n169;
  wire n170;
  wire [3:0] n173;
  wire [3:0] n174;
  wire [3:0] n175;
  wire n178;
  wire n180;
  wire n181;
  wire n183;
  wire n185;
  wire n186;
  wire n188;
  wire n189;
  wire n191;
  wire n192;
  wire n195;
  wire n197;
  wire n198;
  wire n200;
  wire n202;
  wire n203;
  wire n204;
  wire n206;
  wire n208;
  wire n209;
  wire n211;
  wire n213;
  wire n214;
  wire n215;
  wire n216;
  wire n219;
  wire n221;
  wire n222;
  wire n224;
  wire n225;
  wire n227;
  wire n228;
  wire n230;
  wire n231;
  wire n232;
  localparam [15:0] n233 = 16'b0111110000000000;
  wire [14:0] n234;
  wire n235;
  wire n236;
  wire n237;
  wire [5:0] n342;
  wire [9:0] n345;
  wire [15:0] n346;
  wire [4:0] n377;
  wire n378;
  wire n379;
  wire [9:0] n381;
  wire n393;
  wire n394;
  wire n395;
  wire n396;
  wire [3:0] n399;
  wire n400;
  wire n401;
  wire [3:0] n404;
  wire [3:0] n405;
  wire n406;
  wire n407;
  wire [3:0] n410;
  wire [3:0] n411;
  wire [3:0] n412;
  wire [5:0] n517;
  wire [9:0] n520;
  wire [15:0] n521;
  wire [4:0] n552;
  wire n553;
  wire n554;
  wire [9:0] n556;
  wire n568;
  wire n569;
  wire n570;
  wire n571;
  wire [3:0] n574;
  wire n575;
  wire n576;
  wire [3:0] n579;
  wire [3:0] n580;
  wire n581;
  wire n582;
  wire [3:0] n585;
  wire [3:0] n586;
  wire [3:0] n587;
  wire [9:0] n596;
  wire n610;
  wire n612;
  wire n613;
  wire n616;
  wire n618;
  wire n619;
  wire n622;
  wire n623;
  wire [3:0] n624;
  wire n626;
  wire n628;
  wire n629;
  wire n631;
  wire n632;
  wire n634;
  wire n635;
  wire [2:0] n637;
  reg n638;
  reg [3:0] n642;
  reg n646;
  wire [4:0] n649;
  wire [10:0] n650;
  wire [9:0] n659;
  wire n673;
  wire n675;
  wire n676;
  wire n679;
  wire n681;
  wire n682;
  wire n685;
  wire n686;
  wire [3:0] n687;
  wire n689;
  wire n691;
  wire n692;
  wire n694;
  wire n695;
  wire n697;
  wire n698;
  wire [2:0] n700;
  reg n701;
  reg [3:0] n705;
  reg n709;
  wire [4:0] n712;
  wire [10:0] n713;
  wire n715;
  wire n717;
  wire n718;
  wire n721;
  wire n722;
  wire [4:0] n724;
  wire n725;
  wire n726;
  wire [4:0] n728;
  wire n729;
  wire n730;
  wire [4:0] n732;
  wire n733;
  wire n734;
  wire [4:0] n736;
  wire n737;
  wire n738;
  wire [4:0] n740;
  wire n741;
  wire n742;
  wire [4:0] n744;
  wire n745;
  wire n746;
  wire [4:0] n748;
  wire n749;
  wire n750;
  wire [4:0] n752;
  wire n753;
  wire n754;
  wire [4:0] n756;
  wire n757;
  wire n758;
  wire [4:0] n760;
  wire n761;
  wire n762;
  wire [4:0] n764;
  wire [31:0] n765;
  wire [31:0] n767;
  wire [30:0] n768;
  wire [10:0] n769;
  wire n771;
  wire n773;
  wire n774;
  wire n777;
  wire n778;
  wire [4:0] n780;
  wire n781;
  wire n782;
  wire [4:0] n784;
  wire n785;
  wire n786;
  wire [4:0] n788;
  wire n789;
  wire n790;
  wire [4:0] n792;
  wire n793;
  wire n794;
  wire [4:0] n796;
  wire n797;
  wire n798;
  wire [4:0] n800;
  wire n801;
  wire n802;
  wire [4:0] n804;
  wire n805;
  wire n806;
  wire [4:0] n808;
  wire n809;
  wire n810;
  wire [4:0] n812;
  wire n813;
  wire n814;
  wire [4:0] n816;
  wire n817;
  wire n818;
  wire [4:0] n820;
  wire [31:0] n821;
  wire [31:0] n823;
  wire [30:0] n824;
  wire [10:0] n825;
  wire [10:0] n826;
  wire [31:0] n828;
  wire [10:0] n829;
  wire [10:0] n830;
  wire [31:0] n831;
  wire [6:0] n832;
  wire [6:0] n833;
  wire [6:0] n834;
  wire [6:0] n835;
  wire [6:0] n836;
  wire [6:0] n838;
  wire [21:0] n839;
  wire [21:0] n840;
  wire [21:0] n841;
  wire [13:0] n842;
  wire n864;
  wire n865;
  wire [4:0] n867;
  wire n868;
  wire n869;
  wire [4:0] n871;
  wire n872;
  wire n873;
  wire [4:0] n875;
  wire n876;
  wire n877;
  wire [4:0] n879;
  wire n880;
  wire n881;
  wire [4:0] n883;
  wire n884;
  wire n885;
  wire [4:0] n887;
  wire n888;
  wire n889;
  wire [4:0] n891;
  wire n892;
  wire n893;
  wire [4:0] n895;
  wire n896;
  wire n897;
  wire [4:0] n899;
  wire n900;
  wire n901;
  wire [4:0] n903;
  wire n904;
  wire n905;
  wire [4:0] n907;
  wire n908;
  wire n909;
  wire [4:0] n911;
  wire n912;
  wire n913;
  wire [4:0] n915;
  wire n916;
  wire n917;
  wire [4:0] n919;
  wire [31:0] n920;
  wire [31:0] n922;
  wire [31:0] n924;
  wire [6:0] n926;
  wire [6:0] n927;
  wire n929;
  wire n930;
  wire n932;
  wire n934;
  wire n938;
  wire n940;
  wire n942;
  wire [6:0] n945;
  wire [31:0] n946;
  wire [31:0] n947;
  wire [6:0] n949;
  wire [31:0] n950;
  wire n953;
  wire n956;
  wire n959;
  wire n960;
  wire n961;
  wire n963;
  wire n965;
  wire [6:0] n966;
  wire [31:0] n967;
  wire n969;
  wire n972;
  wire [13:0] n976;
  wire [31:0] n977;
  wire [13:0] n978;
  wire n979;
  wire [13:0] n980;
  wire [9:0] n1096;
  wire n1101;
  wire [6:0] n1103;
  wire [9:0] n1105;
  wire [9:0] n1107;
  wire [6:0] n1108;
  wire [9:0] n1109;
  wire [9:0] n1110;
  wire n1111;
  wire n1113;
  wire n1114;
  wire [3:0] n1115;
  wire [4:0] n1116;
  wire [14:0] n1126;
  wire [14:0] n1128;
  wire n1131;
  wire [15:0] n1148;
  wire [15:0] n1150;
  wire [14:0] n1158;
  wire [15:0] n1159;
  wire [15:0] n1162;
  wire [15:0] n1163;
  wire [15:0] n1190;
  wire [15:0] n1218;
  wire [15:0] n1246;
  wire [31:0] n1285;
  wire [47:0] n1286;
  wire [15:0] n1289;
  reg [47:0] n1301;
  assign y = n1289; //(module output)
  /*# ../src/fmul16.vhd:30:10 */
  always @*
    res = n1246; // (isignal)
  initial
    res = 16'b0000000000000000;
  /*# ../src/fmul16.vhd:31:10 */
  always @*
    ffy = n1301; // (isignal)
  initial
    ffy = 48'b000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n73 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n74 = |(n73);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n75 = ~n74;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n77 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n89 = |(n77);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n90 = ~n89;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n91 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n92 = ~n91;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n95 = n92 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n96 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n97 = ~n96;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n100 = n97 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n101 = n90 ? n95 : n100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n102 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n103 = ~n102;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n106 = n103 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n107 = n75 ? n101 : n106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n108 = 1'b0 ? 4'b1010 : n107;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n140 = b[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n141 = |(n140);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n142 = ~n141;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n144 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n156 = |(n144);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n157 = ~n156;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n158 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n159 = ~n158;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n162 = n159 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n163 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n164 = ~n163;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n167 = n164 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n168 = n157 ? n162 : n167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n169 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n170 = ~n169;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n173 = n170 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n174 = n142 ? n168 : n173;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n175 = 1'b0 ? 4'b1010 : n174;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:17 */
  assign n178 = n108 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:34 */
  assign n180 = n175 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:23 */
  assign n181 = n178 | n180;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:21 */
  assign n183 = n108 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:38 */
  assign n185 = n108 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:27 */
  assign n186 = n183 | n185;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:21 */
  assign n188 = n175 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:50 */
  assign n189 = n186 | n188;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:38 */
  assign n191 = n175 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:27 */
  assign n192 = n189 | n191;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:22 */
  assign n195 = n108 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:43 */
  assign n197 = n108 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:32 */
  assign n198 = n195 | n197;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:22 */
  assign n200 = n175 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:44 */
  assign n202 = n175 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:33 */
  assign n203 = n200 | n202;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:54 */
  assign n204 = n203 & n198;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:22 */
  assign n206 = n175 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:43 */
  assign n208 = n175 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:32 */
  assign n209 = n206 | n208;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:22 */
  assign n211 = n108 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:44 */
  assign n213 = n108 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:33 */
  assign n214 = n211 | n213;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:54 */
  assign n215 = n214 & n209;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:57 */
  assign n216 = n204 | n215;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:20 */
  assign n219 = n108 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:41 */
  assign n221 = n175 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:30 */
  assign n222 = n219 | n221;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:23 */
  assign n224 = n108 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:12 */
  assign n225 = n222 | n224;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:44 */
  assign n227 = n175 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:33 */
  assign n228 = n225 | n227;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:19 */
  assign n230 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:33 */
  assign n231 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:28 */
  assign n232 = n230 ^ n231;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:888:14 */
  assign n234 = n233[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:19 */
  assign n235 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:33 */
  assign n236 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:28 */
  assign n237 = n235 ^ n236;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n342 = a[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n345 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n346 = {n342, n345};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n377 = n346[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n378 = |(n377);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n379 = ~n378;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n381 = n346[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n393 = |(n381);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n394 = ~n393;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n395 = n346[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n396 = ~n395;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n399 = n396 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n400 = n346[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n401 = ~n400;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n404 = n401 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n405 = n394 ? n399 : n404;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n406 = n346[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n407 = ~n406;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n410 = n407 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n411 = n379 ? n405 : n410;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n412 = 1'b0 ? 4'b1010 : n411;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n517 = b[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n520 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n521 = {n517, n520};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n552 = n521[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n553 = |(n552);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n554 = ~n553;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n556 = n521[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n568 = |(n556);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n569 = ~n568;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n570 = n521[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n571 = ~n570;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n574 = n571 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n575 = n521[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n576 = ~n575;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n579 = n576 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n580 = n569 ? n574 : n579;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n581 = n521[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n582 = ~n581;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n585 = n582 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n586 = n554 ? n580 : n585;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n587 = 1'b0 ? 4'b1010 : n586;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n596 = n346[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n610 = n412 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n612 = n412 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n613 = n610 | n612;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n616 = n412 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n618 = n412 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n619 = n616 | n618;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n622 = n346[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n623 = ~n622;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n624 = n346[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n626 = n412 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n628 = n412 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n629 = n626 | n628;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n631 = n412 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n632 = n629 | n631;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n634 = n412 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n635 = n632 | n634;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n637 = {n635, n619, n613};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n637)
      3'b100: n638 = 1'b1;
      3'b010: n638 = 1'b0;
      3'b001: n638 = 1'b0;
      default: n638 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n637)
      3'b100: n642 = n624;
      3'b010: n642 = 4'b0001;
      3'b001: n642 = 4'b0001;
      default: n642 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n637)
      3'b100: n646 = n623;
      3'b010: n646 = 1'b1;
      3'b001: n646 = 1'b1;
      default: n646 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n649 = {n646, n642};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n650 = {n638, n596};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n659 = n521[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n673 = n587 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n675 = n587 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n676 = n673 | n675;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n679 = n587 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n681 = n587 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n682 = n679 | n681;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n685 = n521[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n686 = ~n685;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n687 = n521[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n689 = n587 == 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n691 = n587 == 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n692 = n689 | n691;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n694 = n587 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n695 = n692 | n694;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n697 = n587 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n698 = n695 | n697;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n700 = {n698, n682, n676};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n700)
      3'b100: n701 = 1'b1;
      3'b010: n701 = 1'b0;
      3'b001: n701 = 1'b0;
      default: n701 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n700)
      3'b100: n705 = n687;
      3'b010: n705 = 4'b0001;
      3'b001: n705 = 4'b0001;
      default: n705 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  always @*
    case (n700)
      3'b100: n709 = n686;
      3'b010: n709 = 1'b1;
      3'b001: n709 = 1'b1;
      default: n709 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n712 = {n709, n705};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n713 = {n701, n659};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:19 */
  assign n715 = n587 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:45 */
  assign n717 = n587 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:34 */
  assign n718 = n715 | n717;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n721 = n713[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n722 = n721 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n724 = n722 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n725 = n713[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n726 = n725 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n728 = n726 ? 5'b00001 : n724;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n729 = n713[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n730 = n729 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n732 = n730 ? 5'b00010 : n728;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n733 = n713[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n734 = n733 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n736 = n734 ? 5'b00011 : n732;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n737 = n713[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n738 = n737 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n740 = n738 ? 5'b00100 : n736;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n741 = n713[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n742 = n741 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n744 = n742 ? 5'b00101 : n740;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n745 = n713[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n746 = n745 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n748 = n746 ? 5'b00110 : n744;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n749 = n713[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n750 = n749 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n752 = n750 ? 5'b00111 : n748;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n753 = n713[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n754 = n753 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n756 = n754 ? 5'b01000 : n752;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n757 = n713[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n758 = n757 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n760 = n758 ? 5'b01001 : n756;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n761 = n713[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n762 = n761 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n764 = n762 ? 5'b01010 : n760;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n765 = {{27{n764[4]}}, n764}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:34 */
  assign n767 = 32'b00000000000000000000000000001010 - n765;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:954:39 */
  assign n768 = n767[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:954:19 */
  assign n769 = n713 << n768;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:22 */
  assign n771 = n412 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:48 */
  assign n773 = n412 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:37 */
  assign n774 = n771 | n773;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n777 = n650[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n778 = n777 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n780 = n778 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n781 = n650[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n782 = n781 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n784 = n782 ? 5'b00001 : n780;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n785 = n650[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n786 = n785 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n788 = n786 ? 5'b00010 : n784;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n789 = n650[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n790 = n789 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n792 = n790 ? 5'b00011 : n788;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n793 = n650[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n794 = n793 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n796 = n794 ? 5'b00100 : n792;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n797 = n650[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n798 = n797 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n800 = n798 ? 5'b00101 : n796;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n801 = n650[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n802 = n801 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n804 = n802 ? 5'b00110 : n800;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n805 = n650[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n806 = n805 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n808 = n806 ? 5'b00111 : n804;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n809 = n650[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n810 = n809 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n812 = n810 ? 5'b01000 : n808;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n813 = n650[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n814 = n813 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n816 = n814 ? 5'b01001 : n812;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n817 = n650[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n818 = n817 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n820 = n818 ? 5'b01010 : n816;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n821 = {{27{n820[4]}}, n820}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:34 */
  assign n823 = 32'b00000000000000000000000000001010 - n821;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:957:39 */
  assign n824 = n823[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:957:19 */
  assign n825 = n650 << n824;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7 */
  assign n826 = n774 ? n825 : n650;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7 */
  assign n828 = n774 ? n823 : 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n829 = n718 ? n650 : n826;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n830 = n718 ? n769 : n713;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n831 = n718 ? n767 : n828;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:17 */
  assign n832 = {{2{n649[4]}}, n649}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48 */
  assign n833 = {{2{n712[4]}}, n712}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48 */
  assign n834 = n832 + n833;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57 */
  assign n835 = n831[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57 */
  assign n836 = n834 - n835;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:66 */
  assign n838 = n836 + 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n839 = {11'b0, n829};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n840 = {11'b0, n830};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n841 = n839 * n840; // umul
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:966:24 */
  assign n842 = n841[21:8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n864 = n841[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n865 = n864 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n867 = n865 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n868 = n841[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n869 = n868 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n871 = n869 ? 5'b00001 : n867;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n872 = n841[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n873 = n872 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n875 = n873 ? 5'b00010 : n871;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n876 = n841[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n877 = n876 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n879 = n877 ? 5'b00011 : n875;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n880 = n841[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n881 = n880 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n883 = n881 ? 5'b00100 : n879;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n884 = n841[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n885 = n884 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n887 = n885 ? 5'b00101 : n883;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n888 = n841[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n889 = n888 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n891 = n889 ? 5'b00110 : n887;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n892 = n841[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n893 = n892 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n895 = n893 ? 5'b00111 : n891;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n896 = n841[16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n897 = n896 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n899 = n897 ? 5'b01000 : n895;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n900 = n841[17]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n901 = n900 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n903 = n901 ? 5'b01001 : n899;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n904 = n841[18]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n905 = n904 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n907 = n905 ? 5'b01010 : n903;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n908 = n841[19]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n909 = n908 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n911 = n909 ? 5'b01011 : n907;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n912 = n841[20]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n913 = n912 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n915 = n913 ? 5'b01100 : n911;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n916 = n841[21]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n917 = n916 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n919 = n917 ? 5'b01101 : n915;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n920 = {{27{n919[4]}}, n919}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n922 = n920 - 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n924 = n922 - 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n926 = n924[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n927 = n838 + n926;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n929 = |(n842);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n930 = ~n929;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n932 = $signed(n927) <= $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n934 = 1'b1 & n932;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n938 = n934 | 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n940 = $signed(n927) >= $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n942 = 1'b1 & n940;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n945 = n838 + 7'b0001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n946 = {{25{n945[6]}}, n945}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n947 = -n946;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n949 = n960 ? 7'b1110000 : n927;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n950 = n961 ? n947 : n924;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n953 = n942 ? 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n956 = $signed(n927) > $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n959 = n956 ? 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n960 = n942 & n938;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n961 = n942 & n938;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n963 = n938 ? n953 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n965 = n938 ? 1'b0 : n959;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n966 = n930 ? n927 : n949;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n967 = n930 ? n924 : n950;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n969 = n930 ? 1'b1 : n963;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n972 = n930 ? 1'b0 : n965;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n976 = n842 >> n967;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n977 = -n967;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n978 = n842 << n977;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n979 = n967[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n980 = n979 ? n978 : n976;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1096 = n980[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1101 = &(n1096);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1103 = n966 + 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1105 = n1096 + 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1107 = n1101 ? 10'b0000000000 : n1105;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1108 = n1111 ? n1103 : n966;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1109 = n980[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1110 = 1'b0 ? n1107 : n1109;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1111 = n1101 & 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1113 = n1108[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1114 = ~n1113;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1115 = n1108[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1116 = {n1114, n1115};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1126 = {n1116, n1110};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1128 = n972 ? 15'b111110000000000 : n1126;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1131 = n972 ? 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1148 = {n1131, n1128};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1150 = n969 ? 16'b0000000000000000 : n1148;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1158 = n1150[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1159 = {n237, n1158};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5 */
  assign n1162 = {n232, n234};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5 */
  assign n1163 = n228 ? n1162 : n1159;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:5 */
  assign n1190 = n216 ? 16'b0111110000000001 : n1163;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:5 */
  assign n1218 = n192 ? 16'b0111110000000001 : n1190;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:5 */
  assign n1246 = n181 ? 16'bX : n1218;
  /*# ../src/fmul16.vhd:35:13 */
  assign n1285 = ffy[31:0]; // extract
  /*# ../src/fmul16.vhd:35:37 */
  assign n1286 = {n1285, res};
  /*# ../src/fmul16.vhd:36:20 */
  assign n1289 = ffy[47:32]; // extract
  /*# ../src/fmul16.vhd:35:3 */
  always @(posedge clk)
    n1301 <= n1286;
  initial
    n1301 = 48'b000000000000000000000000000000000000000000000000;
endmodule

