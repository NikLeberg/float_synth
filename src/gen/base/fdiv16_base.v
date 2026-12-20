module fdiv16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  (* src="../src/fdiv16.vhd:30.10" *) reg [15:0] res;
  (* src="../src/fdiv16.vhd:31.10" *) reg [95:0] ffy;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n76;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n77;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n78;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n80;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n92;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n93;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n94;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n95;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n98;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n99;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n100;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n103;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n104;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n105;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n106;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n109;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n110;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n111;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n143;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n144;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n145;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n147;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n159;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n160;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n161;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n162;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n165;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n166;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n167;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n170;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n171;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n172;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n173;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n176;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n177;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n178;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1142.7" *) wire n181;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1144.7" *) wire n184;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1144.16" *) wire n186;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1144.16" *) wire n187;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.20" *) wire n189;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.41" *) wire n191;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.30" *) wire n192;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.22" *) wire n194;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.11" *) wire n195;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.45" *) wire n197;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.34" *) wire n198;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1157.23" *) wire n201;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1157.37" *) wire n202;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1157.32" *) wire n203;
  localparam [15:0] n204 = 16'b0000000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1123.14" *) wire [14:0] n205;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.9" *) wire [15:0] n206;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.9" *) wire [15:0] n208;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1148.7" *) wire n212;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1148.20" *) wire n214;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1148.20" *) wire n215;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.20" *) wire n217;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.42" *) wire n219;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.31" *) wire n220;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.22" *) wire n222;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.11" *) wire n223;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.45" *) wire n225;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.34" *) wire n226;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1173.23" *) wire n229;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1173.37" *) wire n230;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1173.32" *) wire n231;
  localparam [15:0] n232 = 16'b0111110000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1123.14" *) wire [14:0] n233;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.9" *) wire [15:0] n234;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.9" *) wire [15:0] n236;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1160.7" *) wire n240;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1160.21" *) wire n242;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1160.21" *) wire n243;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1178.11" *) wire n245;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1180.11" *) wire n248;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1180.20" *) wire n250;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1180.20" *) wire n251;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1187.25" *) wire n253;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1187.39" *) wire n254;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1187.34" *) wire n255;
  localparam [15:0] n256 = 16'b0111110000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1123.14" *) wire [14:0] n257;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1184.11" *) wire n259;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1184.24" *) wire n261;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1184.24" *) wire n262;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1192.25" *) wire n264;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1192.39" *) wire n265;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1192.34" *) wire n266;
  localparam [15:0] n267 = 16'b0000000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1123.14" *) wire [14:0] n268;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1189.11" *) wire n270;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1189.25" *) wire n272;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1189.25" *) wire n273;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1195.25" *) wire n274;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1195.39" *) wire n275;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1195.34" *) wire n276;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2459.49" *) wire [5:0] n381;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2467.15" *) wire [9:0] n384;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2379.14" *) wire [15:0] n385;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n416;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n417;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n418;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n420;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n432;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n433;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n434;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n435;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n438;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n439;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n440;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n443;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n444;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n445;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n446;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n449;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n450;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n451;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2459.49" *) wire [5:0] n556;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2467.15" *) wire [9:0] n559;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2379.14" *) wire [15:0] n560;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n591;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n592;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n593;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n595;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n607;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n608;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n609;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n610;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n613;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n614;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n615;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n618;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n619;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n620;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n621;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n624;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n625;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n626;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:254.27" *) wire [9:0] n635;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) wire n649;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n651;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n652;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) wire n655;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n657;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n658;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.42" *) wire n661;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) wire n662;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [3:0] n663;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) wire n665;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n667;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n668;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n670;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n671;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n673;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n674;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) wire [2:0] n676;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n677;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg [3:0] n681;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n685;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [4:0] n688;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:245.5" *) wire [10:0] n689;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:254.27" *) wire [9:0] n698;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) wire n712;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n714;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n715;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) wire n718;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n720;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n721;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.42" *) wire n724;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) wire n725;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [3:0] n726;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) wire n728;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n730;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n731;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n733;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n734;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n736;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n737;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) wire [2:0] n739;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n740;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg [3:0] n744;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n748;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [4:0] n751;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:245.5" *) wire [10:0] n752;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1222.23" *) wire [6:0] n753;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1222.54" *) wire [6:0] n754;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1222.54" *) wire [6:0] n755;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1222.63" *) wire [6:0] n757;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.25" *) wire n759;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.51" *) wire n761;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.40" *) wire n762;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n765;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n766;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n768;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n769;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n770;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n772;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n773;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n774;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n776;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n777;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n778;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n780;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n781;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n782;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n784;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n785;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n786;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n788;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n789;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n790;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n792;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n793;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n794;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n796;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n797;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n798;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n800;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n801;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n802;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n804;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n805;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire n806;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [4:0] n808;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) wire [31:0] n809;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.40" *) wire [31:0] n811;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1228.47" *) wire [30:0] n812;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1228.26" *) wire [10:0] n813;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1229.32" *) wire [6:0] n814;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1229.32" *) wire [6:0] n815;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.13" *) wire [10:0] n816;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.13" *) wire [6:0] n817;
  localparam [12:0] n820 = 13'b0000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [1:0] n821;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.25" *) wire n823;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.51" *) wire n825;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.40" *) wire n826;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n829;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n830;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n832;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n833;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n834;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n836;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n837;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n838;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n840;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n841;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n842;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n844;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n845;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n846;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n848;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n849;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n850;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n852;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n853;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n854;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n856;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n857;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n858;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n860;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n861;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n862;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n864;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n865;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n866;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n868;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n869;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire n870;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [4:0] n872;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) wire [31:0] n873;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.40" *) wire [31:0] n875;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1235.47" *) wire [30:0] n876;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1235.26" *) wire [10:0] n877;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1236.32" *) wire [6:0] n878;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1236.32" *) wire [6:0] n879;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.13" *) wire [10:0] n880;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.13" *) wire [6:0] n881;
  localparam [25:0] n884 = 26'b00000000000000000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1125.14" *) wire [14:0] n885;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1125.14" *) wire [25:0] n895;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [12:0] n897;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [13:0] n899;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n900;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n903;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n904;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n905;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n906;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n908;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n911;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n912;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n913;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n914;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n915;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n918;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [13:0] n919;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [14:0] n921;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n923;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n924;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n925;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n926;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n927;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n930;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n931;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n932;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n933;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n934;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n935;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n936;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n937;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n939;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [14:0] n940;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [15:0] n942;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n943;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n945;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n946;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n947;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n948;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n949;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n952;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n953;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n954;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n955;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n956;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [10:0] n957;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n958;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n959;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n961;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [15:0] n962;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [16:0] n964;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n965;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n967;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n968;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n969;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n970;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n971;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n974;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n975;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n976;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n977;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n978;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [9:0] n979;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n980;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n981;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n983;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [16:0] n984;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [17:0] n986;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n987;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n989;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n990;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n991;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n992;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n993;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n996;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n997;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n998;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n999;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [8:0] n1001;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1002;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1003;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1005;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [17:0] n1006;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [18:0] n1008;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1009;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1011;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1012;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1013;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1014;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1015;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1018;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1019;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1020;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1021;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1022;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [7:0] n1023;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1024;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1025;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1027;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [18:0] n1028;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [19:0] n1030;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1031;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1033;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1034;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1035;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1036;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1037;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1040;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1041;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1042;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1043;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1044;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [6:0] n1045;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1046;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1047;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1049;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [19:0] n1050;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [20:0] n1052;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1053;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1055;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1056;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1057;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1058;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1059;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1062;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1063;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1064;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1065;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1066;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [5:0] n1067;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1068;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1069;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1071;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [20:0] n1072;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [21:0] n1074;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1075;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1077;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1078;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1079;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1080;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1081;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1084;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1085;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1086;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1087;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1088;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [4:0] n1089;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1090;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1091;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1093;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [21:0] n1094;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [22:0] n1096;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1097;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1099;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1100;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1101;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1102;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1103;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1106;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1107;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1108;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1109;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1110;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [3:0] n1111;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1112;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1113;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1115;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [22:0] n1116;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [23:0] n1118;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1119;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1121;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1122;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1123;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1124;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1125;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1128;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1129;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1130;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1131;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1132;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [2:0] n1133;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1134;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1135;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1137;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [23:0] n1138;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [24:0] n1140;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1141;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1143;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1144;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1145;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1146;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1147;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1150;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1151;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1152;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1153;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1154;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [1:0] n1155;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1156;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1157;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1159;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.52" *) wire [24:0] n1160;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [25:0] n1162;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1163;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1165;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1166;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1167;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1168;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1169;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1006.32" *) wire [12:0] n1172;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1173;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [11:0] n1174;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [12:0] n1175;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire [12:0] n1176;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1177;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire n1178;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1179;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:991.14" *) wire [25:0] n1182;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.35" *) wire [26:0] n1183;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:998.23" *) wire [14:0] n1184;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1126.14" *) wire [12:0] n1186;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.49" *) wire [13:0] n1187;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1188;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) wire [14:0] n1189;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.23" *) wire n1190;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) wire n1198;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:992.14" *) wire [13:0] n1199;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1010.12" *) wire [25:0] n1200;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1242.30" *) wire [13:0] n1201;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1221;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1222;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1224;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1225;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1226;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1228;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1229;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1230;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1232;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1233;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1234;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1236;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1237;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1238;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1240;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1241;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1242;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1244;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1245;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1246;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1248;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1249;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1250;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1252;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1253;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1254;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1256;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1257;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1258;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1260;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1261;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1262;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1264;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1265;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1266;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1268;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1269;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1270;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1272;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1273;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1274;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1276;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [31:0] n1277;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.16" *) wire [31:0] n1279;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.33" *) wire [31:0] n1281;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) wire [6:0] n1283;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) wire [6:0] n1284;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.9" *) wire n1286;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.20" *) wire n1287;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.17" *) wire n1289;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.55" *) wire n1291;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:426.7" *) wire n1295;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.15" *) wire n1297;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:428.9" *) wire n1299;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.38" *) wire [6:0] n1302;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.20" *) wire [31:0] n1303;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.19" *) wire [31:0] n1304;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.7" *) wire n1310;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.16" *) wire n1313;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.5" *) wire n1316;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1317;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire [6:0] n1318;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1319;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire [31:0] n1320;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1322;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1324;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire [6:0] n1325;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire [31:0] n1326;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire n1328;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire n1331;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n1335;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [31:0] n1336;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n1337;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire n1338;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n1339;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:460.38" *) wire [9:0] n1457;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) wire n1462;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) wire [6:0] n1464;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) wire [9:0] n1466;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) wire [9:0] n1468;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:465.26" *) wire [9:0] n1470;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire [9:0] n1471;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire n1472;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire [6:0] n1473;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.55" *) wire n1475;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.45" *) wire n1476;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:409.14" *) wire [3:0] n1477;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:409.14" *) wire [4:0] n1478;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire [14:0] n1488;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire [14:0] n1490;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire n1493;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) wire [15:0] n1510;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) wire [15:0] n1512;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [14:0] n1520;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [15:0] n1521;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1177.9" *) wire [3:0] n1522;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [14:0] n1527;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1177.9" *) reg [14:0] n1528;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire n1531;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1177.9" *) reg n1532;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1141.5" *) wire [3:0] n1568;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.9" *) wire [14:0] n1573;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.9" *) wire [14:0] n1574;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1141.5" *) reg [14:0] n1575;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.9" *) wire n1578;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.9" *) wire n1579;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1141.5" *) reg n1580;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1123.14" *) wire [15:0] n1634;
  (* src="../src/fdiv16.vhd:35.13" *) wire [79:0] n1636;
  (* src="../src/fdiv16.vhd:35.37" *) wire [95:0] n1637;
  (* src="../src/fdiv16.vhd:36.20" *) wire [15:0] n1640;
  (* src="../src/fdiv16.vhd:35.3" *) reg [95:0] n1652;
  assign y = n1640; //(module output)
  /*# ../src/fdiv16.vhd:30:10 */
  (* src="../src/fdiv16.vhd:30.10" *) always @*
    res = n1634; // (isignal)
  (* src="../src/fdiv16.vhd:30.10" *) initial
    res = 16'b0000000000000000;
  /*# ../src/fdiv16.vhd:31:10 */
  (* src="../src/fdiv16.vhd:31.10" *) always @*
    ffy = n1652; // (isignal)
  (* src="../src/fdiv16.vhd:31.10" *) initial
    ffy = 96'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n76 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n77 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n76);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n78 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n77;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n80 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n92 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n80);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n93 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n92;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n94 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n95 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n94;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n98 = n95 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n99 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n100 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n99;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n103 = n100 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n104 = n93 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n98 : n103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n105 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n106 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n105;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n109 = n106 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n110 = n78 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n104 : n109;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n111 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n143 = b[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n144 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n143);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n145 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n144;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n147 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n159 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n147);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n160 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n159;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n161 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n162 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n161;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n165 = n162 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n166 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n167 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n166;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n170 = n167 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n171 = n160 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n165 : n170;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n172 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n173 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n172;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n176 = n173 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n177 = n145 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n171 : n176;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n178 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n177;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1142:7 */
  assign n181 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1142.7" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1144:7 */
  assign n184 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1144.7" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1144:16 */
  assign n186 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1144.16" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1144:16 */
  assign n187 = n184 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1144.16" *) n186;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:20 */
  assign n189 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.20" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:41 */
  assign n191 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.41" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:30 */
  assign n192 = n189 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.30" *) n191;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1150:22 */
  assign n194 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.22" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1150:11 */
  assign n195 = n192 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.11" *) n194;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1150:45 */
  assign n197 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.45" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1150:34 */
  assign n198 = n195 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1150.34" *) n197;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1157:23 */
  assign n201 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1157:37 */
  assign n202 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1157:32 */
  assign n203 = n201 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1157.32" *) n202;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1123:14 */
  assign n205 = n204[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:9 */
  assign n206 = {n203, n205};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:9 */
  assign n208 = n198 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1149.9" *) 16'b0111110000000001 : n206;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1148:7 */
  assign n212 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1148.7" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1148:20 */
  assign n214 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1148.20" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1148:20 */
  assign n215 = n212 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1148.20" *) n214;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:20 */
  assign n217 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.20" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:42 */
  assign n219 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.42" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:31 */
  assign n220 = n217 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.31" *) n219;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1162:22 */
  assign n222 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.22" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1162:11 */
  assign n223 = n220 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.11" *) n222;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1162:45 */
  assign n225 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.45" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1162:34 */
  assign n226 = n223 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1162.34" *) n225;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1173:23 */
  assign n229 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1173:37 */
  assign n230 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1173:32 */
  assign n231 = n229 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1173.32" *) n230;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1123:14 */
  assign n233 = n232[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:9 */
  assign n234 = {n231, n233};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:9 */
  assign n236 = n226 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1161.9" *) 16'b0111110000000001 : n234;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1160:7 */
  assign n240 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1160.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1160:21 */
  assign n242 = n178 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1160.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1160:21 */
  assign n243 = n240 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1160.21" *) n242;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1178:11 */
  assign n245 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1178.11" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1180:11 */
  assign n248 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1180.11" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1180:20 */
  assign n250 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1180.20" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1180:20 */
  assign n251 = n248 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1180.20" *) n250;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1187:25 */
  assign n253 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1187:39 */
  assign n254 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1187:34 */
  assign n255 = n253 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1187.34" *) n254;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1123:14 */
  assign n257 = n256[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1184:11 */
  assign n259 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1184.11" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1184:24 */
  assign n261 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1184.24" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1184:24 */
  assign n262 = n259 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1184.24" *) n261;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1192:25 */
  assign n264 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1192:39 */
  assign n265 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1192:34 */
  assign n266 = n264 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1192.34" *) n265;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1123:14 */
  assign n268 = n267[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1189:11 */
  assign n270 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1189.11" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1189:25 */
  assign n272 = n111 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1189.25" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1189:25 */
  assign n273 = n270 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1189.25" *) n272;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1195:25 */
  assign n274 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1195:39 */
  assign n275 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1195:34 */
  assign n276 = n274 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1195.34" *) n275;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n381 = a[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n384 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n385 = {n381, n384};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n416 = n385[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n417 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n416);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n418 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n417;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n420 = n385[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n432 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n420);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n433 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n432;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n434 = n385[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n435 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n434;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n438 = n435 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n439 = n385[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n440 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n439;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n443 = n440 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n444 = n433 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n438 : n443;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n445 = n385[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n446 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n445;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n449 = n446 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n450 = n418 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n444 : n449;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n451 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n450;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n556 = b[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n559 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n560 = {n556, n559};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n591 = n560[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n592 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n591);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n593 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n592;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n595 = n560[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n607 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n595);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n608 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n607;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n609 = n560[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n610 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n609;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n613 = n610 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n614 = n560[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n615 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n614;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n618 = n615 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n619 = n608 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n613 : n618;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n620 = n560[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n621 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n620;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n624 = n621 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n625 = n593 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n619 : n624;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n626 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n625;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n635 = n385[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n649 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n651 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n652 = n649 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) n651;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n655 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n657 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n658 = n655 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) n657;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n661 = n385[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n662 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) n661;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n663 = n385[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n665 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n667 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n668 = n665 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) n667;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n670 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n671 = n668 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) n670;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n673 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n674 = n671 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) n673;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n676 = {n674, n658, n652};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n676)
      3'b100: n677 = 1'b1;
      3'b010: n677 = 1'b0;
      3'b001: n677 = 1'b0;
      default: n677 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n676)
      3'b100: n681 = n663;
      3'b010: n681 = 4'b0001;
      3'b001: n681 = 4'b0001;
      default: n681 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n676)
      3'b100: n685 = n662;
      3'b010: n685 = 1'b1;
      3'b001: n685 = 1'b1;
      default: n685 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n688 = {n685, n681};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n689 = {n677, n635};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n698 = n560[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n712 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n714 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n715 = n712 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) n714;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n718 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n720 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n721 = n718 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) n720;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n724 = n560[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n725 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) n724;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n726 = n560[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n728 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n730 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n731 = n728 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) n730;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n733 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n734 = n731 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) n733;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n736 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n737 = n734 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) n736;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n739 = {n737, n721, n715};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n739)
      3'b100: n740 = 1'b1;
      3'b010: n740 = 1'b0;
      3'b001: n740 = 1'b0;
      default: n740 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n739)
      3'b100: n744 = n726;
      3'b010: n744 = 4'b0001;
      3'b001: n744 = 4'b0001;
      default: n744 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n739)
      3'b100: n748 = n725;
      3'b010: n748 = 1'b1;
      3'b001: n748 = 1'b1;
      default: n748 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n751 = {n748, n744};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:245:5 */
  assign n752 = {n740, n698};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1222:23 */
  assign n753 = {{2{n688[4]}}, n688}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1222:54 */
  assign n754 = {{2{n751[4]}}, n751}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1222:54 */
  assign n755 = n753 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1222.54" *) n754;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1222:63 */
  assign n757 = n755 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1222.63" *) 7'b0000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1223:25 */
  assign n759 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.25" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1223:51 */
  assign n761 = n626 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.51" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1223:40 */
  assign n762 = n759 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.40" *) n761;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n765 = n752[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n766 = n765 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n768 = n766 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n769 = n752[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n770 = n769 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n772 = n770 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00001 : n768;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n773 = n752[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n774 = n773 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n776 = n774 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00010 : n772;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n777 = n752[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n778 = n777 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n780 = n778 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00011 : n776;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n781 = n752[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n782 = n781 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n784 = n782 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00100 : n780;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n785 = n752[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n786 = n785 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n788 = n786 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00101 : n784;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n789 = n752[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n790 = n789 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n792 = n790 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00110 : n788;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n793 = n752[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n794 = n793 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n796 = n794 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b00111 : n792;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n797 = n752[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n798 = n797 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n800 = n798 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b01000 : n796;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n801 = n752[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n802 = n801 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n804 = n802 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b01001 : n800;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n805 = n752[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n806 = n805 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n808 = n806 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.42" *) 5'b01010 : n804;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:42 */
  assign n809 = {{27{n808[4]}}, n808}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1227:40 */
  assign n811 = 32'b00000000000000000000000000001010 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1227.40" *) n809;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1228:47 */
  assign n812 = n811[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1228:26 */
  assign n813 = n752 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1228.26" *) n812;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1229:32 */
  assign n814 = n811[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1229:32 */
  assign n815 = n757 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1229.32" *) n814;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1223:13 */
  assign n816 = n762 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.13" *) n813 : n752;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1223:13 */
  assign n817 = n762 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1223.13" *) n815 : n757;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n821 = n820[1:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1233:25 */
  assign n823 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.25" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1233:51 */
  assign n825 = n451 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.51" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1233:40 */
  assign n826 = n823 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.40" *) n825;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n829 = n689[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n830 = n829 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n832 = n830 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n833 = n689[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n834 = n833 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n836 = n834 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00001 : n832;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n837 = n689[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n838 = n837 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n840 = n838 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00010 : n836;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n841 = n689[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n842 = n841 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n844 = n842 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00011 : n840;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n845 = n689[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n846 = n845 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n848 = n846 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00100 : n844;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n849 = n689[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n850 = n849 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n852 = n850 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00101 : n848;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n853 = n689[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n854 = n853 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n856 = n854 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00110 : n852;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n857 = n689[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n858 = n857 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n860 = n858 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b00111 : n856;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n861 = n689[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n862 = n861 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n864 = n862 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b01000 : n860;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n865 = n689[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n866 = n865 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n868 = n866 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b01001 : n864;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n869 = n689[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n870 = n869 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n872 = n870 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.42" *) 5'b01010 : n868;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:42 */
  assign n873 = {{27{n872[4]}}, n872}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1234:40 */
  assign n875 = 32'b00000000000000000000000000001010 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1234.40" *) n873;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1235:47 */
  assign n876 = n875[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1235:26 */
  assign n877 = n689 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1235.26" *) n876;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1236:32 */
  assign n878 = n875[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1236:32 */
  assign n879 = n817 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1236.32" *) n878;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1233:13 */
  assign n880 = n826 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.13" *) n877 : n689;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1233:13 */
  assign n881 = n826 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1233.13" *) n879 : n817;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1125:14 */
  assign n885 = n884[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1125:14 */
  assign n895 = {n880, n885};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n897 = n895[25:13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n899 = {1'b0, n897};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n900 = {{1{n899[13]}}, n899}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n903 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n904 = {1'b0, n903};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n905 = {{1{n904[13]}}, n904}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n906 = n900 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n905;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n908 = n906[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n911 = n906[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n912 = n895[25:13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n913 = n908 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n912 : n911;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n914 = n895[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n915 = n908 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n918 = {n913, n914};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n919 = n918[25:12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n921 = {1'b0, n919};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n923 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n924 = {1'b0, n923};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n925 = {{1{n924[13]}}, n924}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n926 = n921 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n925;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n927 = n926[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n930 = n926[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n931 = n895[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n932 = n913[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n933 = {n932, n931};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n934 = n927 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n933 : n930;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n935 = n895[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n936 = n913[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n937 = n927 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n939 = {n936, n934, n935};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n940 = n939[25:11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n942 = {1'b0, n940};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n943 = n942[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n945 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n946 = {1'b0, n945};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n947 = {{1{n946[13]}}, n946}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n948 = n943 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n947;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n949 = n948[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n952 = n948[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n953 = n895[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n954 = n934[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n955 = {n954, n953};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n956 = n949 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n955 : n952;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n957 = n895[10:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n958 = n934[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n959 = n949 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n961 = {n936, n958, n956, n957};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n962 = n961[25:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n964 = {1'b0, n962};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n965 = n964[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n967 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n968 = {1'b0, n967};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n969 = {{1{n968[13]}}, n968}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n970 = n965 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n969;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n971 = n970[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n974 = n970[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n975 = n895[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n976 = n956[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n977 = {n976, n975};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n978 = n971 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n977 : n974;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n979 = n895[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n980 = n956[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n981 = n971 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n983 = {n936, n958, n980, n978, n979};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n984 = n983[25:9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n986 = {1'b0, n984};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n987 = n986[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n989 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n990 = {1'b0, n989};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n991 = {{1{n990[13]}}, n990}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n992 = n987 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n991;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n993 = n992[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n996 = n992[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n997 = n895[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n998 = n978[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n999 = {n998, n997};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1000 = n993 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n999 : n996;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1001 = n895[8:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1002 = n978[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1003 = n993 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1005 = {n936, n958, n980, n1002, n1000, n1001};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1006 = n1005[25:8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1008 = {1'b0, n1006};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1009 = n1008[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1011 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1012 = {1'b0, n1011};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1013 = {{1{n1012[13]}}, n1012}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1014 = n1009 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1013;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1015 = n1014[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1018 = n1014[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1019 = n895[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1020 = n1000[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1021 = {n1020, n1019};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1022 = n1015 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1021 : n1018;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1023 = n895[7:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1024 = n1000[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1025 = n1015 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1027 = {n936, n958, n980, n1002, n1024, n1022, n1023};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1028 = n1027[25:7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1030 = {1'b0, n1028};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1031 = n1030[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1033 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1034 = {1'b0, n1033};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1035 = {{1{n1034[13]}}, n1034}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1036 = n1031 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1035;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1037 = n1036[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1040 = n1036[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1041 = n895[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1042 = n1022[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1043 = {n1042, n1041};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1044 = n1037 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1043 : n1040;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1045 = n895[6:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1046 = n1022[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1047 = n1037 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1049 = {n936, n958, n980, n1002, n1024, n1046, n1044, n1045};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1050 = n1049[25:6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1052 = {1'b0, n1050};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1053 = n1052[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1055 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1056 = {1'b0, n1055};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1057 = {{1{n1056[13]}}, n1056}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1058 = n1053 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1057;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1059 = n1058[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1062 = n1058[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1063 = n895[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1064 = n1044[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1065 = {n1064, n1063};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1066 = n1059 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1065 : n1062;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1067 = n895[5:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1068 = n1044[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1069 = n1059 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1071 = {n936, n958, n980, n1002, n1024, n1046, n1068, n1066, n1067};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1072 = n1071[25:5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1074 = {1'b0, n1072};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1075 = n1074[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1077 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1078 = {1'b0, n1077};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1079 = {{1{n1078[13]}}, n1078}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1080 = n1075 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1079;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1081 = n1080[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1084 = n1080[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1085 = n895[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1086 = n1066[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1087 = {n1086, n1085};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1088 = n1081 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1087 : n1084;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1089 = n895[4:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1090 = n1066[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1091 = n1081 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1093 = {n936, n958, n980, n1002, n1024, n1046, n1068, n1090, n1088, n1089};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1094 = n1093[25:4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1096 = {1'b0, n1094};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1097 = n1096[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1099 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1100 = {1'b0, n1099};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1101 = {{1{n1100[13]}}, n1100}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1102 = n1097 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1103 = n1102[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1106 = n1102[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1107 = n895[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1108 = n1088[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1109 = {n1108, n1107};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1110 = n1103 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1109 : n1106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1111 = n895[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1112 = n1088[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1113 = n1103 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1115 = {n936, n958, n980, n1002, n1024, n1046, n1068, n1090, n1112, n1110, n1111};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1116 = n1115[25:3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1118 = {1'b0, n1116};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1119 = n1118[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1121 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1122 = {1'b0, n1121};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1123 = {{1{n1122[13]}}, n1122}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1124 = n1119 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1123;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1125 = n1124[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1128 = n1124[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1129 = n895[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1130 = n1110[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1131 = {n1130, n1129};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1132 = n1125 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1131 : n1128;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1133 = n895[2:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1134 = n1110[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1135 = n1125 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1137 = {n936, n958, n980, n1002, n1024, n1046, n1068, n1090, n1112, n1134, n1132, n1133};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1138 = n1137[25:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1140 = {1'b0, n1138};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1141 = n1140[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1143 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1144 = {1'b0, n1143};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1145 = {{1{n1144[13]}}, n1144}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1146 = n1141 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1145;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1147 = n1146[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1150 = n1146[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1151 = n895[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1152 = n1132[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1153 = {n1152, n1151};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1154 = n1147 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1153 : n1150;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1155 = n895[1:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1156 = n1132[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1157 = n1147 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1159 = {n936, n958, n980, n1002, n1024, n1046, n1068, n1090, n1112, n1134, n1156, n1154, n1155};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:52 */
  assign n1160 = n1159[25:1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1162 = {1'b0, n1160};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1163 = n1162[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1165 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1166 = {1'b0, n1165};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1167 = {{1{n1166[13]}}, n1166}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1168 = n1163 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1169 = n1168[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1006:32 */
  assign n1172 = n1168[12:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1173 = n895[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1174 = n1154[11:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1175 = {n1174, n1173};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1176 = n1169 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) n1175 : n1172;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1177 = n895[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1178 = n1154[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1179 = n1169 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:991:14 */
  assign n1182 = {n936, n958, n980, n1002, n1024, n1046, n1068, n1090, n1112, n1134, n1156, n1178, n1176, n1177};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:35 */
  assign n1183 = {1'b0, n1182};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:998:23 */
  assign n1184 = n1183[14:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1126:14 */
  assign n1186 = {n816, n821};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:49 */
  assign n1187 = {1'b0, n1186};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1188 = {{1{n1187[13]}}, n1187}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1000:35 */
  assign n1189 = n1184 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1000.35" *) n1188;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:23 */
  assign n1190 = n1189[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1001:7 */
  assign n1198 = n1190 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1001.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:992:14 */
  assign n1199 = {n915, n937, n959, n981, n1003, n1025, n1047, n1069, n1091, n1113, n1135, n1157, n1179, n1198};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1010:12 */
  assign n1200 = {12'b0, n1199};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1242:30 */
  assign n1201 = n1200[13:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1221 = n1200[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1222 = n1221 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1224 = n1222 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1225 = n1200[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1226 = n1225 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1228 = n1226 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00001 : n1224;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1229 = n1200[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1230 = n1229 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1232 = n1230 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00010 : n1228;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1233 = n1200[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1234 = n1233 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1236 = n1234 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00011 : n1232;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1237 = n1200[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1238 = n1237 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1240 = n1238 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00100 : n1236;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1241 = n1200[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1242 = n1241 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1244 = n1242 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00101 : n1240;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1245 = n1200[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1246 = n1245 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1248 = n1246 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00110 : n1244;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1249 = n1200[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1250 = n1249 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1252 = n1250 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00111 : n1248;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1253 = n1200[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1254 = n1253 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1256 = n1254 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01000 : n1252;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1257 = n1200[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1258 = n1257 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1260 = n1258 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01001 : n1256;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1261 = n1200[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1262 = n1261 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1264 = n1262 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01010 : n1260;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1265 = n1200[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1266 = n1265 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1268 = n1266 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01011 : n1264;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1269 = n1200[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1270 = n1269 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1272 = n1270 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01100 : n1268;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1273 = n1200[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1274 = n1273 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1276 = n1274 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01101 : n1272;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1277 = {{27{n1276[4]}}, n1276}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n1279 = n1277 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.16" *) 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n1281 = n1279 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.33" *) 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1283 = n1281[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1284 = n881 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) n1283;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n1286 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.9" *) (n1201);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n1287 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.20" *) n1286;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n1289 = $signed(n1284) <= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.17" *) $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n1291 = 1'b1 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.55" *) n1289;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n1295 = n1291 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:426.7" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n1297 = $signed(n1284) >= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.15" *) $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n1299 = 1'b1 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:428.9" *) n1297;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n1302 = n881 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.38" *) 7'b0001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n1303 = {{25{n1302[6]}}, n1302}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n1304 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.19" *) n1303;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n1310 = n1299 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n1313 = $signed(n1284) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.16" *) $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n1316 = n1313 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.5" *) 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1317 = n1299 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1295;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1318 = n1317 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) 7'b1110000 : n1284;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1319 = n1299 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1295;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1320 = n1319 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1304 : n1281;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1322 = n1295 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1310 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1324 = n1295 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) 1'b0 : n1316;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1325 = n1287 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) n1284 : n1318;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1326 = n1287 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) n1281 : n1320;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1328 = n1287 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) 1'b1 : n1322;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1331 = n1287 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) 1'b0 : n1324;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1335 = n1201 >> (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1326;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1336 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1326;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1337 = n1201 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1336;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1338 = n1326[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1339 = n1338 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1337 : n1335;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1457 = n1339[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1462 = &(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) (n1457);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1464 = n1325 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1466 = n1457 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1468 = n1462 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) 10'b0000000000 : n1466;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1470 = n1339[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1471 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) n1468 : n1470;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1472 = n1462 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1473 = n1472 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) n1464 : n1325;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1475 = n1473[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1476 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.45" *) n1475;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1477 = n1473[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1478 = {n1476, n1477};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1488 = {n1478, n1471};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1490 = n1331 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) 15'b111110000000000 : n1488;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1493 = n1331 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1510 = {n1493, n1490};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1512 = n1328 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) 16'b0000000000000000 : n1510;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1520 = n1512[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1521 = {n276, n1520};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1177:9 */
  assign n1522 = {n273, n262, n251, n245};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1527 = n1521[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1177:9 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1177.9" *) always @*
    case (n1522)
      4'b1000: n1528 = n268;
      4'b0100: n1528 = n257;
      4'b0010: n1528 = 15'b111110000000001;
      4'b0001: n1528 = 15'bX;
      default: n1528 = n1527;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1531 = n1521[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1177:9 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1177.9" *) always @*
    case (n1522)
      4'b1000: n1532 = n266;
      4'b0100: n1532 = n255;
      4'b0010: n1532 = 1'b0;
      4'b0001: n1532 = 1'bX;
      default: n1532 = n1531;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1141:5 */
  assign n1568 = {n243, n215, n187, n181};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:9 */
  assign n1573 = n208[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:9 */
  assign n1574 = n236[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1141:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1141.5" *) always @*
    case (n1568)
      4'b1000: n1575 = n1574;
      4'b0100: n1575 = n1573;
      4'b0010: n1575 = 15'b111110000000001;
      4'b0001: n1575 = 15'bX;
      default: n1575 = n1528;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1149:9 */
  assign n1578 = n208[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1161:9 */
  assign n1579 = n236[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1141:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:1141.5" *) always @*
    case (n1568)
      4'b1000: n1580 = n1579;
      4'b0100: n1580 = n1578;
      4'b0010: n1580 = 1'b0;
      4'b0001: n1580 = 1'bX;
      default: n1580 = n1532;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:1123:14 */
  assign n1634 = {n1580, n1575};
  /*# ../src/fdiv16.vhd:35:13 */
  assign n1636 = ffy[79:0]; // extract
  /*# ../src/fdiv16.vhd:35:37 */
  assign n1637 = {n1636, res};
  /*# ../src/fdiv16.vhd:36:20 */
  assign n1640 = ffy[95:80]; // extract
  /*# ../src/fdiv16.vhd:35:3 */
  (* src="../src/fdiv16.vhd:35.3" *) always @(posedge clk)
    n1652 <= n1637;
  (* src="../src/fdiv16.vhd:35.3" *) initial
    n1652 = 96'b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
endmodule

