module fmul16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  (* src="../src/fmul16.vhd:31.10" *) reg [31:0] ffa;
  (* src="../src/fmul16.vhd:32.10" *) reg [31:0] ffb;
  (* src="../src/fmul16.vhd:34.10" *) reg [15:0] res;
  (* src="../src/fmul16.vhd:36.10" *) reg [47:0] ffy;
  (* src="../src/fmul16.vhd:43.17" *) wire [15:0] n8;
  (* src="../src/fmul16.vhd:43.41" *) wire [31:0] n16;
  (* src="../src/fmul16.vhd:44.17" *) wire [15:0] n17;
  (* src="../src/fmul16.vhd:44.41" *) wire [31:0] n25;
  (* src="../src/fmul16.vhd:46.17" *) wire [31:0] n26;
  (* src="../src/fmul16.vhd:46.41" *) wire [47:0] n27;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n90;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n91;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n92;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n94;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n106;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n107;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n108;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n109;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n112;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n113;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n114;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n117;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n118;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n119;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n120;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n123;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n124;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n125;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n157;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n158;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n159;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n161;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n173;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n174;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n175;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n176;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n179;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n180;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n181;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n184;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n185;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n186;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n187;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n190;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n191;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n192;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.17" *) wire n195;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.34" *) wire n197;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.23" *) wire n198;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.21" *) wire n200;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.38" *) wire n202;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.27" *) wire n203;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:908.21" *) wire n205;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.50" *) wire n206;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:908.38" *) wire n208;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:908.27" *) wire n209;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.22" *) wire n212;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.43" *) wire n214;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.32" *) wire n215;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.22" *) wire n217;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.44" *) wire n219;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.33" *) wire n220;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.54" *) wire n221;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.22" *) wire n223;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.43" *) wire n225;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.32" *) wire n226;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:915.22" *) wire n228;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:915.44" *) wire n230;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:915.33" *) wire n231;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.54" *) wire n232;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.57" *) wire n233;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.20" *) wire n236;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.41" *) wire n238;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.30" *) wire n239;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.23" *) wire n241;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.12" *) wire n242;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.44" *) wire n244;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.33" *) wire n245;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:924.19" *) wire n247;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:924.33" *) wire n248;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:924.28" *) wire n249;
  localparam [15:0] n250 = 16'b0111110000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:888.14" *) wire [14:0] n251;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:927.19" *) wire n252;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:927.33" *) wire n253;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:927.28" *) wire n254;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2459.49" *) wire [5:0] n359;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2467.15" *) wire [9:0] n362;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2379.14" *) wire [15:0] n363;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n394;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n395;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n396;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n398;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n410;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n411;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n412;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n413;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n416;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n417;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n418;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n421;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n422;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n423;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n424;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n427;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n428;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n429;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2459.49" *) wire [5:0] n534;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2467.15" *) wire [9:0] n537;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2379.14" *) wire [15:0] n538;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n569;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n570;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n571;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n573;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n585;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n586;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n587;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n588;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n591;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n592;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n593;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n596;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n597;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n598;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n599;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n602;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n603;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n604;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:254.27" *) wire [9:0] n613;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) wire n627;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n629;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n630;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) wire n633;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n635;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n636;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.42" *) wire n639;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) wire n640;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [3:0] n641;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) wire n643;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n645;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n646;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n648;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n649;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n651;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n652;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) wire [2:0] n654;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n655;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg [3:0] n659;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n663;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [4:0] n666;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:245.5" *) wire [10:0] n667;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:254.27" *) wire [9:0] n676;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) wire n690;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n692;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n693;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) wire n696;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n698;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n699;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.42" *) wire n702;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) wire n703;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [3:0] n704;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) wire n706;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n708;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n709;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n711;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n712;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n714;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n715;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) wire [2:0] n717;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n718;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg [3:0] n722;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n726;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [4:0] n729;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:245.5" *) wire [10:0] n730;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.19" *) wire n732;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.45" *) wire n734;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.34" *) wire n735;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n738;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n739;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n741;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n742;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n743;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n745;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n746;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n747;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n749;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n750;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n751;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n753;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n754;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n755;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n757;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n758;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n759;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n761;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n762;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n763;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n765;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n766;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n767;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n769;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n770;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n771;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n773;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n774;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n775;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n777;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n778;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire n779;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [4:0] n781;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) wire [31:0] n782;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.34" *) wire [31:0] n784;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:954.39" *) wire [30:0] n785;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:954.19" *) wire [10:0] n786;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.22" *) wire n788;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.48" *) wire n790;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.37" *) wire n791;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n794;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n795;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n797;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n798;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n799;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n801;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n802;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n803;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n805;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n806;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n807;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n809;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n810;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n811;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n813;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n814;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n815;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n817;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n818;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n819;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n821;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n822;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n823;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n825;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n826;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n827;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n829;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n830;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n831;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n833;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n834;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire n835;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [4:0] n837;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) wire [31:0] n838;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.34" *) wire [31:0] n840;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:957.39" *) wire [30:0] n841;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:957.19" *) wire [10:0] n842;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.7" *) wire [10:0] n843;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.7" *) wire [31:0] n845;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.7" *) wire [10:0] n846;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.7" *) wire [10:0] n847;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.7" *) wire [31:0] n848;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.17" *) wire [6:0] n849;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.48" *) wire [6:0] n850;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.48" *) wire [6:0] n851;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.57" *) wire [6:0] n852;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.57" *) wire [6:0] n853;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.66" *) wire [6:0] n855;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:965.24" *) wire [21:0] n856;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:965.24" *) wire [21:0] n857;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:965.24" *) wire [21:0] n858;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:966.24" *) wire [13:0] n859;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n881;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n882;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n884;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n885;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n886;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n888;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n889;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n890;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n892;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n893;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n894;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n896;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n897;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n898;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n900;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n901;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n902;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n904;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n905;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n906;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n908;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n909;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n910;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n912;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n913;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n914;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n916;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n917;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n918;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n920;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n921;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n922;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n924;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n925;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n926;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n928;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n929;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n930;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n932;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n933;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n934;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n936;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [31:0] n937;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.16" *) wire [31:0] n939;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.33" *) wire [31:0] n941;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) wire [6:0] n943;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) wire [6:0] n944;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.9" *) wire n946;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.20" *) wire n947;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.17" *) wire n949;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.55" *) wire n951;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:426.7" *) wire n955;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.15" *) wire n957;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:428.9" *) wire n959;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.38" *) wire [6:0] n962;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.20" *) wire [31:0] n963;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.19" *) wire [31:0] n964;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.7" *) wire n970;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.16" *) wire n973;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.5" *) wire n976;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n977;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire [6:0] n978;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n979;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire [31:0] n980;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n982;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n984;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire [6:0] n985;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire [31:0] n986;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire n988;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire n991;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n995;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [31:0] n996;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n997;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire n998;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n999;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:460.38" *) wire [9:0] n1115;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) wire n1120;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) wire [6:0] n1122;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) wire [9:0] n1124;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) wire [9:0] n1126;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:465.26" *) wire [9:0] n1128;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire [9:0] n1129;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire n1130;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire [6:0] n1131;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.55" *) wire n1133;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.45" *) wire n1134;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:409.14" *) wire [3:0] n1135;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:409.14" *) wire [4:0] n1136;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire [14:0] n1146;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire [14:0] n1148;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire n1151;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) wire [15:0] n1168;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) wire [15:0] n1170;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [14:0] n1178;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [15:0] n1179;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.5" *) wire [15:0] n1182;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.5" *) wire [15:0] n1183;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.5" *) wire [15:0] n1210;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.5" *) wire [15:0] n1238;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.5" *) wire [15:0] n1266;
  (* src="../src/fmul16.vhd:51.20" *) wire [15:0] n1305;
  (* src="../src/fmul16.vhd:41.5" *) reg [31:0] n1317;
  (* src="../src/fmul16.vhd:41.5" *) reg [31:0] n1318;
  (* src="../src/fmul16.vhd:41.5" *) reg [47:0] n1319;
  assign y = n1305; //(module output)
  /*# ../src/fmul16.vhd:31:10 */
  (* src="../src/fmul16.vhd:31.10" *) always @*
    ffa = n1317; // (isignal)
  (* src="../src/fmul16.vhd:31.10" *) initial
    ffa = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:32:10 */
  (* src="../src/fmul16.vhd:32.10" *) always @*
    ffb = n1318; // (isignal)
  (* src="../src/fmul16.vhd:32.10" *) initial
    ffb = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:34:10 */
  (* src="../src/fmul16.vhd:34.10" *) always @*
    res = n1266; // (isignal)
  (* src="../src/fmul16.vhd:34.10" *) initial
    res = 16'b0000000000000000;
  /*# ../src/fmul16.vhd:36:10 */
  (* src="../src/fmul16.vhd:36.10" *) always @*
    ffy = n1319; // (isignal)
  (* src="../src/fmul16.vhd:36.10" *) initial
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
  assign n91 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n90);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n92 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n91;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n94 = ffa[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n106 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n94);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n107 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n108 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n109 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n108;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n112 = n109 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n113 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n114 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n113;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n117 = n114 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n118 = n107 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n112 : n117;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n119 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n120 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n119;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n123 = n120 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n124 = n92 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n118 : n123;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n125 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n124;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n157 = ffb[30:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n158 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n157);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n159 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n158;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n161 = ffb[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n173 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n161);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n174 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n173;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n175 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n176 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n175;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n179 = n176 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n180 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n181 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n180;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n184 = n181 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n185 = n174 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n179 : n184;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n186 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n187 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n186;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n190 = n187 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n191 = n159 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n185 : n190;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n192 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n191;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:17 */
  assign n195 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.17" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:34 */
  assign n197 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.34" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:23 */
  assign n198 = n195 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.23" *) n197;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:21 */
  assign n200 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.21" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:38 */
  assign n202 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.38" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:27 */
  assign n203 = n200 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.27" *) n202;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:21 */
  assign n205 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:908.21" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:50 */
  assign n206 = n203 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.50" *) n205;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:38 */
  assign n208 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:908.38" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:908:27 */
  assign n209 = n206 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:908.27" *) n208;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:22 */
  assign n212 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.22" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:43 */
  assign n214 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.43" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:32 */
  assign n215 = n212 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.32" *) n214;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:22 */
  assign n217 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.22" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:44 */
  assign n219 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.44" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:33 */
  assign n220 = n217 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.33" *) n219;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:54 */
  assign n221 = n220 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.54" *) n215;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:22 */
  assign n223 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.22" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:43 */
  assign n225 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.43" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:32 */
  assign n226 = n223 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.32" *) n225;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:22 */
  assign n228 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:915.22" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:44 */
  assign n230 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:915.44" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:915:33 */
  assign n231 = n228 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:915.33" *) n230;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:914:54 */
  assign n232 = n231 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:914.54" *) n226;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:913:57 */
  assign n233 = n221 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:913.57" *) n232;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:20 */
  assign n236 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.20" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:41 */
  assign n238 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.41" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:30 */
  assign n239 = n236 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.30" *) n238;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:23 */
  assign n241 = n125 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.23" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:12 */
  assign n242 = n239 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.12" *) n241;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:44 */
  assign n244 = n192 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.44" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:920:33 */
  assign n245 = n242 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:920.33" *) n244;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:19 */
  assign n247 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:33 */
  assign n248 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:924:28 */
  assign n249 = n247 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:924.28" *) n248;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:888:14 */
  assign n251 = n250[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:19 */
  assign n252 = ffa[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:33 */
  assign n253 = ffb[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:927:28 */
  assign n254 = n252 ^ (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:927.28" *) n253;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n359 = ffa[31:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n362 = ffa[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n363 = {n359, n362};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n394 = n363[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n395 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n394);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n396 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n395;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n398 = n363[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n410 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n398);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n411 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n410;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n412 = n363[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n413 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n412;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n416 = n413 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n417 = n363[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n418 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n417;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n421 = n418 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n422 = n411 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n416 : n421;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n423 = n363[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n424 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n423;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n427 = n424 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n428 = n396 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n422 : n427;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n429 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n428;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n534 = ffb[31:26]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n537 = ffb[25:16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n538 = {n534, n537};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n569 = n538[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n570 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n569);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n571 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n570;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n573 = n538[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n585 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n573);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n586 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n585;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n587 = n538[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n588 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n587;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n591 = n588 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n592 = n538[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n593 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n592;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n596 = n593 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n597 = n586 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n591 : n596;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n598 = n538[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n599 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n598;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n602 = n599 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n603 = n571 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n597 : n602;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n604 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n603;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n613 = n363[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n627 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n629 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n630 = n627 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) n629;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n633 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n635 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n636 = n633 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) n635;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n639 = n363[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n640 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) n639;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n641 = n363[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n643 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n645 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n646 = n643 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) n645;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n648 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n649 = n646 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) n648;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n651 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n652 = n649 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) n651;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n654 = {n652, n636, n630};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n654)
      3'b100: n655 = 1'b1;
      3'b010: n655 = 1'b0;
      3'b001: n655 = 1'b0;
      default: n655 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n654)
      3'b100: n659 = n641;
      3'b010: n659 = 4'b0001;
      3'b001: n659 = 4'b0001;
      default: n659 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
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
  assign n690 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n692 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n693 = n690 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) n692;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n696 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n698 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n699 = n696 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) n698;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n702 = n538[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n703 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) n702;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n704 = n538[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n706 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n708 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n709 = n706 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) n708;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n711 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n712 = n709 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) n711;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n714 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n715 = n712 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) n714;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n717 = {n715, n699, n693};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n717)
      3'b100: n718 = 1'b1;
      3'b010: n718 = 1'b0;
      3'b001: n718 = 1'b0;
      default: n718 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n717)
      3'b100: n722 = n704;
      3'b010: n722 = 4'b0001;
      3'b001: n722 = 4'b0001;
      default: n722 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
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
  assign n732 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.19" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:45 */
  assign n734 = n604 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.45" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:34 */
  assign n735 = n732 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.34" *) n734;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n738 = n730[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n739 = n738 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n741 = n739 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n742 = n730[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n743 = n742 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n745 = n743 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00001 : n741;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n746 = n730[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n747 = n746 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n749 = n747 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00010 : n745;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n750 = n730[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n751 = n750 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n753 = n751 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00011 : n749;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n754 = n730[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n755 = n754 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n757 = n755 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00100 : n753;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n758 = n730[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n759 = n758 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n761 = n759 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00101 : n757;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n762 = n730[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n763 = n762 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n765 = n763 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00110 : n761;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n766 = n730[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n767 = n766 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n769 = n767 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b00111 : n765;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n770 = n730[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n771 = n770 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n773 = n771 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b01000 : n769;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n774 = n730[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n775 = n774 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n777 = n775 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b01001 : n773;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n778 = n730[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n779 = n778 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n781 = n779 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.36" *) 5'b01010 : n777;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:36 */
  assign n782 = {{27{n781[4]}}, n781}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:953:34 */
  assign n784 = 32'b00000000000000000000000000001010 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:953.34" *) n782;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:954:39 */
  assign n785 = n784[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:954:19 */
  assign n786 = n730 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:954.19" *) n785;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:22 */
  assign n788 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.22" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:48 */
  assign n790 = n429 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.48" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:37 */
  assign n791 = n788 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.37" *) n790;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n794 = n667[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n795 = n794 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n797 = n795 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n798 = n667[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n799 = n798 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n801 = n799 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00001 : n797;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n802 = n667[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n803 = n802 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n805 = n803 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00010 : n801;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n806 = n667[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n807 = n806 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n809 = n807 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00011 : n805;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n810 = n667[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n811 = n810 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n813 = n811 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00100 : n809;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n814 = n667[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n815 = n814 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n817 = n815 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00101 : n813;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n818 = n667[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n819 = n818 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n821 = n819 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00110 : n817;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n822 = n667[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n823 = n822 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n825 = n823 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b00111 : n821;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n826 = n667[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n827 = n826 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n829 = n827 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b01000 : n825;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n830 = n667[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n831 = n830 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n833 = n831 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b01001 : n829;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n834 = n667[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n835 = n834 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n837 = n835 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.36" *) 5'b01010 : n833;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:36 */
  assign n838 = {{27{n837[4]}}, n837}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:956:34 */
  assign n840 = 32'b00000000000000000000000000001010 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:956.34" *) n838;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:957:39 */
  assign n841 = n840[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:957:19 */
  assign n842 = n667 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:957.19" *) n841;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7 */
  assign n843 = n791 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.7" *) n842 : n667;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:955:7 */
  assign n845 = n791 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:955.7" *) n840 : 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n846 = n735 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.7" *) n667 : n843;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n847 = n735 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.7" *) n786 : n730;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:952:7 */
  assign n848 = n735 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:952.7" *) n784 : n845;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:17 */
  assign n849 = {{2{n666[4]}}, n666}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48 */
  assign n850 = {{2{n729[4]}}, n729}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:48 */
  assign n851 = n849 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.48" *) n850;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57 */
  assign n852 = n848[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:57 */
  assign n853 = n851 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.57" *) n852;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:964:66 */
  assign n855 = n853 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:964.66" *) 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n856 = {11'b0, n846};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n857 = {11'b0, n847};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:965:24 */
  assign n858 = n856 * (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:965.24" *) n857; // umul
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:966:24 */
  assign n859 = n858[21:8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n881 = n858[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n882 = n881 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n884 = n882 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n885 = n858[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n886 = n885 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n888 = n886 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00001 : n884;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n889 = n858[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n890 = n889 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n892 = n890 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00010 : n888;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n893 = n858[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n894 = n893 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n896 = n894 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00011 : n892;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n897 = n858[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n898 = n897 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n900 = n898 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00100 : n896;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n901 = n858[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n902 = n901 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n904 = n902 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00101 : n900;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n905 = n858[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n906 = n905 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n908 = n906 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00110 : n904;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n909 = n858[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n910 = n909 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n912 = n910 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00111 : n908;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n913 = n858[16]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n914 = n913 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n916 = n914 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01000 : n912;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n917 = n858[17]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n918 = n917 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n920 = n918 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01001 : n916;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n921 = n858[18]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n922 = n921 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n924 = n922 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01010 : n920;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n925 = n858[19]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n926 = n925 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n928 = n926 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01011 : n924;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n929 = n858[20]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n930 = n929 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n932 = n930 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01100 : n928;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n933 = n858[21]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n934 = n933 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n936 = n934 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01101 : n932;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n937 = {{27{n936[4]}}, n936}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n939 = n937 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.16" *) 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n941 = n939 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.33" *) 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n943 = n941[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n944 = n855 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) n943;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n946 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.9" *) (n859);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n947 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.20" *) n946;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n949 = $signed(n944) <= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.17" *) $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n951 = 1'b1 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.55" *) n949;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n955 = n951 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:426.7" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n957 = $signed(n944) >= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.15" *) $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n959 = 1'b1 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:428.9" *) n957;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n962 = n855 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.38" *) 7'b0001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n963 = {{25{n962[6]}}, n962}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n964 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.19" *) n963;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n970 = n959 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n973 = $signed(n944) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.16" *) $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n976 = n973 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.5" *) 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n977 = n959 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n955;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n978 = n977 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) 7'b1110000 : n944;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n979 = n959 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n955;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n980 = n979 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n964 : n941;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n982 = n955 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n970 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n984 = n955 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) 1'b0 : n976;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n985 = n947 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) n944 : n978;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n986 = n947 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) n941 : n980;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n988 = n947 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) 1'b1 : n982;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n991 = n947 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) 1'b0 : n984;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n995 = n859 >> (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n986;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n996 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n986;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n997 = n859 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n996;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n998 = n986[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n999 = n998 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n997 : n995;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1115 = n999[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1120 = &(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) (n1115);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1122 = n985 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1124 = n1115 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1126 = n1120 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) 10'b0000000000 : n1124;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1128 = n999[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1129 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) n1126 : n1128;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1130 = n1120 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1131 = n1130 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) n1122 : n985;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1133 = n1131[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1134 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.45" *) n1133;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1135 = n1131[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1136 = {n1134, n1135};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1146 = {n1136, n1129};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1148 = n991 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) 15'b111110000000000 : n1146;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1151 = n991 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1168 = {n1151, n1148};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1170 = n988 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) 16'b0000000000000000 : n1168;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1178 = n1170[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1179 = {n254, n1178};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5 */
  assign n1182 = {n249, n251};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:919:5 */
  assign n1183 = n245 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:919.5" *) n1182 : n1179;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:912:5 */
  assign n1210 = n233 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:912.5" *) 16'b0111110000000001 : n1183;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:907:5 */
  assign n1238 = n209 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:907.5" *) 16'b0111110000000001 : n1210;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:905:5 */
  assign n1266 = n198 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:905.5" *) 16'bX : n1238;
  /*# ../src/fmul16.vhd:51:20 */
  assign n1305 = ffy[47:32]; // extract
  /*# ../src/fmul16.vhd:41:5 */
  (* src="../src/fmul16.vhd:41.5" *) always @(posedge clk)
    n1317 <= n16;
  (* src="../src/fmul16.vhd:41.5" *) initial
    n1317 = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:41:5 */
  (* src="../src/fmul16.vhd:41.5" *) always @(posedge clk)
    n1318 <= n25;
  (* src="../src/fmul16.vhd:41.5" *) initial
    n1318 = 32'b00000000000000000000000000000000;
  /*# ../src/fmul16.vhd:41:5 */
  (* src="../src/fmul16.vhd:41.5" *) always @(posedge clk)
    n1319 <= n27;
  (* src="../src/fmul16.vhd:41.5" *) initial
    n1319 = 48'b000000000000000000000000000000000000000000000000;
endmodule

