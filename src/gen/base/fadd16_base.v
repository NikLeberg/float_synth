module fadd16_base
  (input  clk,
   input  [15:0] a,
   input  [15:0] b,
   output [15:0] y);
  (* src="../src/fadd16.vhd:30.10" *) reg [15:0] res;
  (* src="../src/fadd16.vhd:31.10" *) reg [111:0] ffy;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n77;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n78;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n79;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n81;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n93;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n94;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n95;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n96;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n99;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n100;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n101;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n104;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n105;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n106;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n107;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n110;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n111;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n112;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n144;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n145;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n146;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n148;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n160;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n161;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n162;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n163;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n166;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n167;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n168;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n171;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n172;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n173;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n174;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n177;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n178;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n179;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.17" *) wire n182;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.34" *) wire n184;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.23" *) wire n185;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.20" *) wire n187;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.37" *) wire n189;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.26" *) wire n190;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:739.20" *) wire n192;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.49" *) wire n193;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:739.37" *) wire n195;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:739.26" *) wire n196;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.19" *) wire n198;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.41" *) wire n200;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.29" *) wire n201;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.7" *) wire n202;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.19" *) wire n204;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.41" *) wire n206;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.29" *) wire n207;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.7" *) wire n208;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.20" *) wire n211;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.41" *) wire n213;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.30" *) wire n214;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.20" *) wire n217;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.41" *) wire n219;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.30" *) wire n220;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.20" *) wire n223;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.43" *) wire n225;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.31" *) wire n226;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2459.49" *) wire [5:0] n332;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2467.15" *) wire [9:0] n335;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2379.14" *) wire [15:0] n336;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n367;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n368;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n369;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n371;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n383;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n384;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n385;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n386;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n389;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n390;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n391;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n394;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n395;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n396;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n397;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n400;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n401;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n402;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2459.49" *) wire [5:0] n507;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2467.15" *) wire [9:0] n510;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2379.14" *) wire [15:0] n511;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n542;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n543;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n544;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n546;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n558;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n559;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n560;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n561;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n564;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n565;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n566;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n569;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n570;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n571;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n572;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n575;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n576;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n577;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:254.27" *) wire [9:0] n586;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) wire n600;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n602;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n603;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) wire n606;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n608;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n609;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.42" *) wire n612;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) wire n613;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [3:0] n614;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) wire n616;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n618;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n619;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n621;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n622;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n624;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n625;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) wire [2:0] n627;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n628;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg [3:0] n632;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n636;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [4:0] n639;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:245.5" *) wire [10:0] n640;
  localparam [13:0] n641 = 14'b00000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire n642;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [1:0] n643;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:254.27" *) wire [9:0] n652;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) wire n666;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n668;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) wire n669;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) wire n672;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n674;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) wire n675;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.42" *) wire n678;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) wire n679;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [3:0] n680;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) wire n682;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n684;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) wire n685;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n687;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) wire n688;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n690;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) wire n691;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) wire [2:0] n693;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n694;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg [3:0] n698;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) reg n702;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:251.14" *) wire [4:0] n705;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:245.5" *) wire [10:0] n706;
  localparam [13:0] n707 = 14'b00000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire n708;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [1:0] n709;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:784.24" *) wire n710;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:784.43" *) wire [5:0] n711;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:784.53" *) wire [5:0] n712;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:784.53" *) wire [5:0] n713;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.17" *) wire [31:0] n714;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.17" *) wire n716;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:786.28" *) wire n717;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:786.47" *) wire [5:0] n718;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n719;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n720;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:790.22" *) wire n721;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.20" *) wire [31:0] n722;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.20" *) wire n724;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:792.22" *) wire [5:0] n725;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:793.43" *) wire [30:0] n727;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n728;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:793.22" *) wire [13:0] n729;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n730;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:795.28" *) wire n731;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:795.47" *) wire [5:0] n732;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:798.42" *) wire [30:0] n735;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:358.16" *) wire [3:0] n741;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n743;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n746;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n748;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n749;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n750;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n751;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n752;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n753;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n755;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n756;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n757;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n758;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n759;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n760;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n762;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n763;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n764;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n765;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n766;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n767;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n769;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n770;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n771;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n772;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n773;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n774;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n776;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n777;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n778;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n779;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n780;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n781;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n783;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n784;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n785;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n786;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n787;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n788;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n790;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n791;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n792;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n793;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n794;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n795;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n797;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n798;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n799;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n800;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n801;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n802;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n804;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n805;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n806;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n807;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n808;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n809;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n811;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n812;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n813;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n814;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n815;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n816;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n818;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n819;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n820;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n821;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n822;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n823;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n825;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n826;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n827;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n828;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n829;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n830;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n832;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n833;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n834;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n835;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n836;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n837;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n839;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n840;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n841;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n842;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n843;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.20" *) wire [31:0] n844;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.20" *) wire n846;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:800.25" *) wire n847;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:800.44" *) wire [5:0] n848;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n849;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n850;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.19" *) wire n851;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n852;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n853;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n854;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n855;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.9" *) wire [13:0] n856;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.9" *) wire [13:0] n857;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.9" *) wire n860;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.20" *) wire [31:0] n861;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.20" *) wire n863;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:812.28" *) wire n864;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:812.47" *) wire [5:0] n865;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n866;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n867;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:816.22" *) wire n868;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.20" *) wire [31:0] n869;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.20" *) wire n871;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:818.43" *) wire [30:0] n873;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n874;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:818.22" *) wire [13:0] n875;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.14" *) wire [13:0] n876;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:820.28" *) wire n877;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:820.47" *) wire [5:0] n878;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:823.42" *) wire [30:0] n881;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:358.16" *) wire [3:0] n887;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n889;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n892;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n894;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n895;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n896;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n897;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n898;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n899;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n901;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n902;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n903;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n904;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n905;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n906;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n908;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n909;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n910;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n911;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n912;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n913;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n915;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n916;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n917;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n918;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n919;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n920;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n922;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n923;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n924;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n925;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n926;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n927;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n929;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n930;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n931;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n932;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n933;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n934;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n936;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n937;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n938;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n939;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n940;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n941;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n943;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n944;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n945;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n946;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n947;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n948;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n950;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n951;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n952;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n953;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n954;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n955;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n957;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n958;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n959;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n960;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n961;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n962;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n964;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n965;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n966;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n967;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n968;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n969;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n971;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n972;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n973;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n974;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n975;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n976;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n978;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n979;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n980;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n981;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n982;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire [31:0] n983;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) wire n985;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:718.22" *) wire [13:0] n986;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.19" *) wire n987;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) wire n988;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) wire n989;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) wire [13:0] n991;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) wire [13:0] n993;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) wire [5:0] n995;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) wire n998;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) wire n1000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) wire [13:0] n1001;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) wire [13:0] n1003;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) wire [5:0] n1004;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) wire n1006;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) wire n1007;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) wire [13:0] n1008;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) wire [13:0] n1009;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) wire [5:0] n1010;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) wire n1011;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) wire n1013;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) wire [13:0] n1014;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) wire [13:0] n1015;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) wire [5:0] n1016;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) wire n1019;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) wire n1020;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) wire [13:0] n1021;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) wire [13:0] n1023;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) wire [5:0] n1024;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) wire n1027;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) wire n1028;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:826.28" *) wire n1029;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:826.32" *) wire n1030;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:719.22" *) wire [12:0] n1031;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.11" *) wire n1032;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.23" *) wire n1033;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.20" *) wire n1034;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:719.22" *) wire [13:0] n1035;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:828.26" *) wire [13:0] n1036;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:829.20" *) wire n1037;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:719.22" *) wire [13:0] n1038;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:831.26" *) wire [13:0] n1039;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:833.20" *) wire n1040;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:835.20" *) wire n1041;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:832.9" *) wire n1042;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.7" *) wire [13:0] n1043;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.7" *) wire n1044;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:838.10" *) wire n1045;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:838.22" *) wire n1046;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:838.7" *) wire n1048;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1068;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1069;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1071;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1072;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1073;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1075;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1076;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1077;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1079;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1080;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1081;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1083;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1084;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1085;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1087;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1088;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1089;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1091;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1092;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1093;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1095;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1096;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1097;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1099;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1100;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1101;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1103;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1104;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1105;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1107;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1108;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1109;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1111;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1112;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1113;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1115;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1116;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1117;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1119;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1120;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire n1121;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [4:0] n1123;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) wire [31:0] n1124;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.16" *) wire [31:0] n1126;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.33" *) wire [31:0] n1128;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.12" *) wire [6:0] n1130;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) wire [6:0] n1131;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) wire [6:0] n1132;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.9" *) wire n1134;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.20" *) wire n1135;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.17" *) wire n1137;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.55" *) wire n1139;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:426.7" *) wire n1143;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.15" *) wire n1145;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:428.9" *) wire n1147;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.38" *) wire [5:0] n1150;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.20" *) wire [31:0] n1151;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.19" *) wire [31:0] n1152;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.7" *) wire n1158;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.16" *) wire n1161;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.5" *) wire n1164;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1165;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire [6:0] n1166;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1167;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire [31:0] n1168;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1170;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) wire n1172;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire [6:0] n1173;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire [31:0] n1174;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire n1176;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) wire n1179;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n1183;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [31:0] n1184;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n1185;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire n1186;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) wire [13:0] n1187;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:460.38" *) wire [9:0] n1303;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) wire n1308;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) wire [6:0] n1310;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) wire [9:0] n1312;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) wire [9:0] n1314;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:465.26" *) wire [9:0] n1316;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire [9:0] n1317;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire n1318;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) wire [6:0] n1319;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.55" *) wire n1321;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.45" *) wire n1322;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:409.14" *) wire [3:0] n1323;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:409.14" *) wire [4:0] n1324;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire [14:0] n1334;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire [14:0] n1336;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) wire n1339;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) wire [15:0] n1356;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) wire [15:0] n1358;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [14:0] n1366;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:410.14" *) wire [15:0] n1367;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.5" *) wire [15:0] n1371;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.5" *) wire [15:0] n1410;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.5" *) wire [15:0] n1446;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.5" *) wire [15:0] n1482;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.5" *) wire [15:0] n1518;
  (* src="../src/fadd16.vhd:35.13" *) wire [95:0] n1569;
  (* src="../src/fadd16.vhd:35.37" *) wire [111:0] n1570;
  (* src="../src/fadd16.vhd:36.20" *) wire [15:0] n1573;
  (* src="../src/fadd16.vhd:35.3" *) reg [111:0] n1585;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:358.16" *) wire [15:0] n1587;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:358.16" *) wire n1588;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:358.16" *) wire [15:0] n1590;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:358.16" *) wire n1591;
  assign y = n1573; //(module output)
  /*# ../src/fadd16.vhd:30:10 */
  (* src="../src/fadd16.vhd:30.10" *) always @*
    res = n1518; // (isignal)
  (* src="../src/fadd16.vhd:30.10" *) initial
    res = 16'b0000000000000000;
  /*# ../src/fadd16.vhd:31:10 */
  (* src="../src/fadd16.vhd:31.10" *) always @*
    ffy = n1585; // (isignal)
  (* src="../src/fadd16.vhd:31.10" *) initial
    ffy = 112'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n77 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n78 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n77);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n79 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n78;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n81 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n93 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n81);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n94 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n93;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n95 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n96 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n95;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n99 = n96 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n100 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n101 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n104 = n101 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n105 = n94 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n99 : n104;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n106 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n107 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n106;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n110 = n107 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n111 = n79 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n105 : n110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n112 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n144 = b[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n145 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n144);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n146 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n145;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n148 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n160 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n148);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n161 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n160;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n162 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n163 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n162;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n166 = n163 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n167 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n168 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n171 = n168 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n172 = n161 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n166 : n171;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n173 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n174 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n173;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n177 = n174 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n178 = n146 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n172 : n177;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n179 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n178;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:17 */
  assign n182 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.17" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:34 */
  assign n184 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.34" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:23 */
  assign n185 = n182 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.23" *) n184;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:20 */
  assign n187 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.20" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:37 */
  assign n189 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.37" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:26 */
  assign n190 = n187 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.26" *) n189;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:20 */
  assign n192 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:739.20" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:49 */
  assign n193 = n190 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.49" *) n192;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:37 */
  assign n195 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:739.37" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:739:26 */
  assign n196 = n193 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:739.26" *) n195;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:19 */
  assign n198 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.19" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:41 */
  assign n200 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.41" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:29 */
  assign n201 = n200 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.29" *) n198;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:741:7 */
  assign n202 = n196 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:741.7" *) n201;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:19 */
  assign n204 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.19" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:41 */
  assign n206 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.41" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:29 */
  assign n207 = n206 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.29" *) n204;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:742:7 */
  assign n208 = n202 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:742.7" *) n207;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:20 */
  assign n211 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.20" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:41 */
  assign n213 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.41" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:30 */
  assign n214 = n211 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.30" *) n213;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:20 */
  assign n217 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.20" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:41 */
  assign n219 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.41" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:30 */
  assign n220 = n217 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.30" *) n219;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:20 */
  assign n223 = n112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.20" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:43 */
  assign n225 = n179 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.43" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:31 */
  assign n226 = n225 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.31" *) n223;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n332 = a[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n335 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n336 = {n332, n335};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n367 = n336[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n368 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n367);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n369 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n368;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n371 = n336[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n383 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n371);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n384 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n383;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n385 = n336[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n386 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n385;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n389 = n386 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n390 = n336[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n391 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n390;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n394 = n391 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n395 = n384 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n389 : n394;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n396 = n336[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n397 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n396;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n400 = n397 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n401 = n369 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n395 : n400;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n402 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n401;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2459:49 */
  assign n507 = b[15:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2467:15 */
  assign n510 = b[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2379:14 */
  assign n511 = {n507, n510};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n542 = n511[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n543 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n542);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n544 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n543;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n546 = n511[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n558 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n546);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n559 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n558;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n560 = n511[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n561 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n560;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n564 = n561 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n565 = n511[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n566 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n565;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n569 = n566 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n570 = n559 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n564 : n569;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n571 = n511[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n572 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n571;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n575 = n572 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n576 = n544 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n570 : n575;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n577 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n576;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:254:27 */
  assign n586 = n336[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:7 */
  assign n600 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n602 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n603 = n600 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) n602;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n606 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n608 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n609 = n606 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) n608;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n612 = n336[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n613 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) n612;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n614 = n336[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n616 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n618 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n619 = n616 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) n618;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n621 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n622 = n619 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) n621;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n624 = n402 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n625 = n622 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) n624;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n627 = {n625, n609, n603};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n627)
      3'b100: n628 = 1'b1;
      3'b010: n628 = 1'b0;
      3'b001: n628 = 1'b0;
      default: n628 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n627)
      3'b100: n632 = n614;
      3'b010: n632 = 4'b0001;
      3'b001: n632 = 4'b0001;
      default: n632 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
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
  assign n666 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n668 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:256:21 */
  assign n669 = n666 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:256.21" *) n668;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:7 */
  assign n672 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.7" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n674 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:259:25 */
  assign n675 = n672 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:259.25" *) n674;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:42 */
  assign n678 = n511[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:270:35 */
  assign n679 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:270.35" *) n678;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:251:14 */
  assign n680 = n511[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:7 */
  assign n682 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.7" *) 4'b1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n684 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:23 */
  assign n685 = n682 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.23" *) n684;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n687 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:36 */
  assign n688 = n685 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.36" *) n687;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n690 = n577 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:267:46 */
  assign n691 = n688 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:267.46" *) n690;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  assign n693 = {n691, n675, n669};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n693)
      3'b100: n694 = 1'b1;
      3'b010: n694 = 1'b0;
      3'b001: n694 = 1'b0;
      default: n694 = 1'b1;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
    case (n693)
      3'b100: n698 = n680;
      3'b010: n698 = 4'b0001;
      3'b001: n698 = 4'b0001;
      default: n698 = 4'b1111;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:255:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:255.5" *) always @*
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
  assign n713 = n711 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:784.53" *) n712;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:17 */
  assign n714 = {{26{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:17 */
  assign n716 = $signed(n714) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.17" *) $signed(32'b11111111111111111111111111110011);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:786:28 */
  assign n717 = n705[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:786:47 */
  assign n718 = {n717, n705};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n719 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n720 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:790:22 */
  assign n721 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:790.22" *) (n720);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:20 */
  assign n722 = {{26{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:20 */
  assign n724 = $signed(n722) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.20" *) $signed(32'b00000000000000000000000000000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:792:22 */
  assign n725 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:792.22" *) n713;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:793:43 */
  assign n727 = {{25{n725[5]}}, n725}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n728 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:793:22 */
  assign n729 = n728 >> (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:793.22" *) n727;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n730 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:795:28 */
  assign n731 = n705[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:795:47 */
  assign n732 = {n731, n705};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:798:42 */
  assign n735 = {{25{n725[5]}}, n725}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n741 = n725[3:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n743 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n746 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n748 = $signed(32'b00000000000000000000000000001101) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n746);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n749 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n750 = n749[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n751 = n750 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n1588;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n752 = n748 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n751 : n1588;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n753 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n755 = $signed(32'b00000000000000000000000000001100) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n753);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n756 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n757 = n756[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n758 = n757 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n752;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n759 = n755 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n758 : n752;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n760 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n762 = $signed(32'b00000000000000000000000000001011) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n760);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n763 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n764 = n763[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n765 = n764 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n759;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n766 = n762 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n765 : n759;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n767 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n769 = $signed(32'b00000000000000000000000000001010) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n767);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n770 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n771 = n770[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n772 = n771 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n766;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n773 = n769 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n772 : n766;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n774 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n776 = $signed(32'b00000000000000000000000000001001) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n774);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n777 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n778 = n777[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n779 = n778 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n773;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n780 = n776 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n779 : n773;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n781 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n783 = $signed(32'b00000000000000000000000000001000) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n781);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n784 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n785 = n784[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n786 = n785 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n780;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n787 = n783 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n786 : n780;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n788 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n790 = $signed(32'b00000000000000000000000000000111) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n788);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n791 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n792 = n791[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n793 = n792 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n787;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n794 = n790 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n793 : n787;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n795 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n797 = $signed(32'b00000000000000000000000000000110) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n795);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n798 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n799 = n798[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n800 = n799 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n794;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n801 = n797 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n800 : n794;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n802 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n804 = $signed(32'b00000000000000000000000000000101) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n802);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n805 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n806 = n805[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n807 = n806 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n801;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n808 = n804 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n807 : n801;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n809 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n811 = $signed(32'b00000000000000000000000000000100) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n809);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n812 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n813 = n812[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n814 = n813 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n808;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n815 = n811 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n814 : n808;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n816 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n818 = $signed(32'b00000000000000000000000000000011) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n816);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n819 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n820 = n819[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n821 = n820 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n815;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n822 = n818 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n821 : n815;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n823 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n825 = $signed(32'b00000000000000000000000000000010) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n823);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n826 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n827 = n826[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n828 = n827 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n822;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n829 = n825 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n828 : n822;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n830 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n832 = $signed(32'b00000000000000000000000000000001) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n830);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n833 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n834 = n833[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n835 = n834 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n829;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n836 = n832 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n835 : n829;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n837 = {1'b0, n735};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n839 = $signed(32'b00000000000000000000000000000000) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n837);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n840 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n841 = n840[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n842 = n841 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n836;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n843 = n839 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n842 : n836;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:20 */
  assign n844 = {{26{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:20 */
  assign n846 = n844 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.20" *) 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:800:25 */
  assign n847 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:800:44 */
  assign n848 = {n847, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n849 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n850 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:19 */
  assign n851 = $unsigned(n849) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.19" *) $unsigned(n850);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n852 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n853 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n854 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n855 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n856 = n851 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.9" *) n852 : n854;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n857 = n851 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.9" *) n853 : n855;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:802:9 */
  assign n860 = n851 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:802.9" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:20 */
  assign n861 = {{26{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:20 */
  assign n863 = $signed(n861) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.20" *) $signed(32'b00000000000000000000000000001101);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:812:28 */
  assign n864 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:812:47 */
  assign n865 = {n864, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n866 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n867 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:816:22 */
  assign n868 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:816.22" *) (n867);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:20 */
  assign n869 = {{26{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:20 */
  assign n871 = $signed(n869) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.20" *) $signed(32'b00000000000000000000000000000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:818:43 */
  assign n873 = {{25{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n874 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:818:22 */
  assign n875 = n874 >> (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:818.22" *) n873;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:14 */
  assign n876 = {n642, n640, n643};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:820:28 */
  assign n877 = n639[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:820:47 */
  assign n878 = {n877, n639};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:823:42 */
  assign n881 = {{25{n713[5]}}, n713}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n887 = n713[3:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n889 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n892 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n894 = $signed(32'b00000000000000000000000000001101) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n892);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n895 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n896 = n895[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n897 = n896 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n1591;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n898 = n894 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n897 : n1591;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n899 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n901 = $signed(32'b00000000000000000000000000001100) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n899);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n902 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n903 = n902[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n904 = n903 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n898;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n905 = n901 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n904 : n898;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n906 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n908 = $signed(32'b00000000000000000000000000001011) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n906);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n909 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n910 = n909[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n911 = n910 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n905;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n912 = n908 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n911 : n905;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n913 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n915 = $signed(32'b00000000000000000000000000001010) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n913);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n916 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n917 = n916[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n918 = n917 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n912;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n919 = n915 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n918 : n912;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n920 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n922 = $signed(32'b00000000000000000000000000001001) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n920);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n923 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n924 = n923[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n925 = n924 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n919;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n926 = n922 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n925 : n919;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n927 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n929 = $signed(32'b00000000000000000000000000001000) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n927);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n930 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n931 = n930[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n932 = n931 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n926;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n933 = n929 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n932 : n926;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n934 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n936 = $signed(32'b00000000000000000000000000000111) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n934);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n937 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n938 = n937[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n939 = n938 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n933;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n940 = n936 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n939 : n933;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n941 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n943 = $signed(32'b00000000000000000000000000000110) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n941);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n944 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n945 = n944[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n946 = n945 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n940;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n947 = n943 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n946 : n940;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n948 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n950 = $signed(32'b00000000000000000000000000000101) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n948);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n951 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n952 = n951[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n953 = n952 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n947;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n954 = n950 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n953 : n947;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n955 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n957 = $signed(32'b00000000000000000000000000000100) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n955);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n958 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n959 = n958[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n960 = n959 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n954;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n961 = n957 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n960 : n954;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n962 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n964 = $signed(32'b00000000000000000000000000000011) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n962);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n965 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n966 = n965[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n967 = n966 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n961;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n968 = n964 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n967 : n961;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n969 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n971 = $signed(32'b00000000000000000000000000000010) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n969);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n972 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n973 = n972[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n974 = n973 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n968;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n975 = n971 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n974 : n968;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n976 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n978 = $signed(32'b00000000000000000000000000000001) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n976);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n979 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n980 = n979[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n981 = n980 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n975;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n982 = n978 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n981 : n975;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n983 = {1'b0, n881};  // uext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:12 */
  assign n985 = $signed(32'b00000000000000000000000000000000) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.12" *) $signed(n983);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:718:22 */
  assign n986 = {n708, n706, n709};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:19 */
  assign n987 = n986[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:361:23 */
  assign n988 = n987 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:361.23" *) n982;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:360:7 */
  assign n989 = n985 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:360.7" *) n988 : n982;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n991 = n871 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) n876 : 14'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n993 = n871 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) n875 : 14'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n995 = n871 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) n878 : 6'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n998 = n871 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:817:7 */
  assign n1000 = n871 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:817.7" *) n989 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1001 = n863 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) n866 : n991;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1003 = n863 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) 14'b00000000000000 : n993;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1004 = n863 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) n865 : n995;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1006 = n863 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) 1'b1 : n998;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:811:7 */
  assign n1007 = n863 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:811.7" *) n868 : n1000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1008 = n846 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) n856 : n1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1009 = n846 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) n857 : n1003;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1010 = n846 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) n848 : n1004;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1011 = n846 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) n860 : n1006;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:799:7 */
  assign n1013 = n846 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:799.7" *) 1'b0 : n1007;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1014 = n724 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) n730 : n1008;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1015 = n724 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) n729 : n1009;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1016 = n724 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) n732 : n1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1019 = n724 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) 1'b0 : n1011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:791:7 */
  assign n1020 = n724 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:791.7" *) n843 : n1013;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1021 = n716 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) n719 : n1014;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1023 = n716 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) 14'b00000000000000 : n1015;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1024 = n716 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) n718 : n1016;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1027 = n716 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) 1'b0 : n1019;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:785:7 */
  assign n1028 = n716 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:785.7" *) n721 : n1020;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:826:28 */
  assign n1029 = n1023[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:826:32 */
  assign n1030 = n1029 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:826.32" *) n1028;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1031 = n1023[13:1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:11 */
  assign n1032 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:23 */
  assign n1033 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:20 */
  assign n1034 = n1032 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.20" *) n1033;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1035 = {n1031, n1030};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:828:26 */
  assign n1036 = n1021 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:828.26" *) n1035;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:829:20 */
  assign n1037 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:719:22 */
  assign n1038 = {n1031, n1030};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:831:26 */
  assign n1039 = n1021 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:831.26" *) n1038;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:833:20 */
  assign n1040 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:835:20 */
  assign n1041 = b[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:832:9 */
  assign n1042 = n1027 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:832.9" *) n1040 : n1041;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7 */
  assign n1043 = n1034 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.7" *) n1036 : n1039;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:827:7 */
  assign n1044 = n1034 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:827.7" *) n1037 : n1042;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:10 */
  assign n1045 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:838.10" *) (n1043);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:22 */
  assign n1046 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:838.22" *) n1045;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:838:7 */
  assign n1048 = n1046 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:838.7" *) 1'b0 : n1044;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1068 = n1043[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1069 = n1068 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1071 = n1069 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1072 = n1043[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1073 = n1072 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1075 = n1073 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00001 : n1071;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1076 = n1043[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1077 = n1076 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1079 = n1077 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00010 : n1075;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1080 = n1043[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1081 = n1080 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1083 = n1081 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00011 : n1079;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1084 = n1043[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1085 = n1084 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1087 = n1085 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00100 : n1083;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1088 = n1043[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1089 = n1088 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1091 = n1089 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00101 : n1087;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1092 = n1043[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1093 = n1092 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1095 = n1093 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00110 : n1091;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1096 = n1043[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1097 = n1096 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1099 = n1097 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b00111 : n1095;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1100 = n1043[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1101 = n1100 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1103 = n1101 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01000 : n1099;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1104 = n1043[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1105 = n1104 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1107 = n1105 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01001 : n1103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1108 = n1043[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1109 = n1108 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1111 = n1109 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01010 : n1107;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1112 = n1043[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1113 = n1112 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1115 = n1113 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01011 : n1111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1116 = n1043[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1117 = n1116 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1119 = n1117 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01100 : n1115;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1120 = n1043[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1121 = n1120 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1123 = n1121 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:420.16" *) 5'b01101 : n1119;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:420:16 */
  assign n1124 = {{27{n1123[4]}}, n1123}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:16 */
  assign n1126 = n1124 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.16" *) 32'b00000000000000000000000000001010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:421:33 */
  assign n1128 = n1126 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:421.33" *) 32'b00000000000000000000000000000010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:12 */
  assign n1130 = {{1{n1024[5]}}, n1024}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1131 = n1128[6:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:422:39 */
  assign n1132 = n1130 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:422.39" *) n1131;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:9 */
  assign n1134 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.9" *) (n1043);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:20 */
  assign n1135 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.20" *) n1134;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:17 */
  assign n1137 = $signed(n1132) <= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.17" *) $signed(7'b1110000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:55 */
  assign n1139 = 1'b1 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.55" *) n1137;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:426:7 */
  assign n1143 = n1139 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:426.7" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:15 */
  assign n1145 = $signed(n1132) >= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.15" *) $signed(7'b1100110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:428:9 */
  assign n1147 = 1'b1 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:428.9" *) n1145;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:38 */
  assign n1150 = n1024 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.38" *) 6'b001111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:20 */
  assign n1151 = {{26{n1150[5]}}, n1150}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:430:19 */
  assign n1152 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:430.19" *) n1151;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:427:7 */
  assign n1158 = n1147 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:427.7" *) 1'b0 : 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:16 */
  assign n1161 = $signed(n1132) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.16" *) $signed(7'b0001110);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:434:5 */
  assign n1164 = n1161 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:434.5" *) 1'b1 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1165 = n1147 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1143;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1166 = n1165 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) 7'b1110000 : n1132;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1167 = n1147 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1143;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1168 = n1167 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1152 : n1128;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1170 = n1143 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) n1158 : 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:425:5 */
  assign n1172 = n1143 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:425.5" *) 1'b0 : n1164;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1173 = n1135 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) n1132 : n1166;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1174 = n1135 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) n1128 : n1168;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1176 = n1135 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) 1'b1 : n1170;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:423:5 */
  assign n1179 = n1135 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:423.5" *) 1'b0 : n1172;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1183 = n1043 >> (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1174;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1184 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1174;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1185 = n1043 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1184;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1186 = n1174[31]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:444:23 */
  assign n1187 = n1186 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:444.23" *) n1185 : n1183;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:460:38 */
  assign n1303 = n1187[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n1308 = &(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) (n1303);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n1310 = n1173 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) 7'b0000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n1312 = n1303 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n1314 = n1308 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) 10'b0000000000 : n1312;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:465:26 */
  assign n1316 = n1187[11:2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1317 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) n1314 : n1316;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1318 = n1308 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:459:7 */
  assign n1319 = n1318 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:459.7" *) n1310 : n1173;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:55 */
  assign n1321 = n1319[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:470:45 */
  assign n1322 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:470.45" *) n1321;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1323 = n1319[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:409:14 */
  assign n1324 = {n1322, n1323};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1334 = {n1324, n1317};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1336 = n1179 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) 15'b111110000000000 : n1334;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:440:5 */
  assign n1339 = n1179 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:440.5" *) 1'b0 : 1'bX;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1356 = {n1339, n1336};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:437:5 */
  assign n1358 = n1176 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:437.5" *) 16'b0000000000000000 : n1356;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1366 = n1358[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:410:14 */
  assign n1367 = {n1048, n1366};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:752:5 */
  assign n1371 = n226 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:752.5" *) 16'b1000000000000000 : n1367;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:749:5 */
  assign n1410 = n220 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:749.5" *) 16'b1111110000000000 : n1371;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:746:5 */
  assign n1446 = n214 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:746.5" *) 16'b0111110000000000 : n1410;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:738:5 */
  assign n1482 = n208 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:738.5" *) 16'b0111110000000001 : n1446;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:736:5 */
  assign n1518 = n185 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:736.5" *) 16'bX : n1482;
  /*# ../src/fadd16.vhd:35:13 */
  assign n1569 = ffy[95:0]; // extract
  /*# ../src/fadd16.vhd:35:37 */
  assign n1570 = {n1569, res};
  /*# ../src/fadd16.vhd:36:20 */
  assign n1573 = ffy[111:96]; // extract
  /*# ../src/fadd16.vhd:35:3 */
  (* src="../src/fadd16.vhd:35.3" *) always @(posedge clk)
    n1585 <= n1570;
  (* src="../src/fadd16.vhd:35.3" *) initial
    n1585 = 112'b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1587 = {2'bX, n743};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1588 = n1587[n741 * 1 +: 1]; //(Bmux)
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1590 = {2'bX, n889};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:358:16 */
  assign n1591 = n1590[n887 * 1 +: 1]; //(Bmux)
endmodule

