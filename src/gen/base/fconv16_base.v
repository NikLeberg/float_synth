module fconv16_base
  (input  clk,
   input  [15:0] a,
   output [15:0] y);
  (* src="../src/fconv16.vhd:30.10" *) reg [15:0] res;
  (* src="../src/fconv16.vhd:31.10" *) reg [47:0] ffy;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2795.17" *) wire [31:0] n19;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2795.17" *) wire n21;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2799.27" *) wire n23;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2800.27" *) wire [15:0] n24;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n27;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n28;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n30;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n31;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n32;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n34;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n35;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n36;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n38;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n39;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n40;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n42;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n43;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n44;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n46;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n47;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n48;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n50;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n51;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n52;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n54;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n55;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n56;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n58;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n59;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n60;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n62;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n63;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n64;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n66;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n67;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n68;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n70;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n71;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n72;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n74;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n75;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n76;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n78;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n79;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n80;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n82;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n83;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n84;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n86;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n87;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire n88;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) wire [4:0] n90;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.16" *) wire [7:0] n93;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2803.16" *) wire n96;
  localparam [15:0] n98 = 16'b0111110000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2773.14" *) wire [14:0] n99;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2809.54" *) wire [31:0] n100;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2809.53" *) wire [31:0] n102;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2809.41" *) wire [30:0] n103;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2809.20" *) wire [15:0] n104;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2811.28" *) wire [9:0] n105;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) wire n125;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) wire [4:0] n127;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) wire [9:0] n129;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) wire [9:0] n131;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2818.11" *) wire n133;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2818.11" *) wire [4:0] n134;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2818.11" *) wire [9:0] n135;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2834.32" *) wire [4:0] n137;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2835.56" *) wire n138;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2835.47" *) wire n139;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2781.14" *) wire [3:0] n140;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2781.14" *) wire [4:0] n141;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2803.7" *) wire [15:0] n142;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2803.7" *) wire [15:0] n143;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2803.7" *) wire [15:0] n144;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2795.5" *) wire [15:0] n160;
  (* src="../src/fconv16.vhd:35.13" *) wire [31:0] n190;
  (* src="../src/fconv16.vhd:35.37" *) wire [47:0] n191;
  (* src="../src/fconv16.vhd:36.20" *) wire [15:0] n194;
  (* src="../src/fconv16.vhd:35.3" *) reg [47:0] n206;
  assign y = n194; //(module output)
  /*# ../src/fconv16.vhd:30:10 */
  (* src="../src/fconv16.vhd:30.10" *) always @*
    res = n160; // (isignal)
  (* src="../src/fconv16.vhd:30.10" *) initial
    res = 16'b0000000000000000;
  /*# ../src/fconv16.vhd:31:10 */
  (* src="../src/fconv16.vhd:31.10" *) always @*
    ffy = n206; // (isignal)
  (* src="../src/fconv16.vhd:31.10" *) initial
    ffy = 48'b000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:17 */
  assign n19 = {{16{a[15]}}, a}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:17 */
  assign n21 = n19 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2795.17" *) 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2799:27 */
  assign n23 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2800:27 */
  assign n24 = $signed(a) >= (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2800.27" *) 0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2800.27" *) a : -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2800.27" *) a;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n27 = n24[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n28 = n27 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n30 = n28 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n31 = n24[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n32 = n31 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n34 = n32 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00001 : n30;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n35 = n24[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n36 = n35 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n38 = n36 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00010 : n34;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n39 = n24[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n40 = n39 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n42 = n40 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00011 : n38;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n43 = n24[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n44 = n43 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n46 = n44 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00100 : n42;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n47 = n24[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n48 = n47 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n50 = n48 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00101 : n46;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n51 = n24[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n52 = n51 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n54 = n52 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00110 : n50;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n55 = n24[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n56 = n55 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n58 = n56 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b00111 : n54;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n59 = n24[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n60 = n59 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n62 = n60 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01000 : n58;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n63 = n24[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n64 = n63 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n66 = n64 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01001 : n62;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n67 = n24[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n68 = n67 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n70 = n68 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01010 : n66;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n71 = n24[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n72 = n71 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n74 = n72 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01011 : n70;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n75 = n24[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n76 = n75 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n78 = n76 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01100 : n74;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n79 = n24[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n80 = n79 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n82 = n80 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01101 : n78;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n83 = n24[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n84 = n83 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n86 = n84 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01110 : n82;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n87 = n24[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n88 = n87 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n90 = n88 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2802.28" *) 5'b01111 : n86;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:16 */
  assign n93 = {{3{n90[4]}}, n90}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:16 */
  assign n96 = $unsigned(n93) > (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2803.16" *) $unsigned(8'b00001111);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2773:14 */
  assign n99 = n98[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:54 */
  assign n100 = {{27{n90[4]}}, n90}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:53 */
  assign n102 = 32'b00000000000000000000000000001111 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2809.53" *) n100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:41 */
  assign n103 = n102[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:20 */
  assign n104 = n24 << (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2809.20" *) n103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2811:28 */
  assign n105 = n104[14:5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n125 = &(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.8" *) (n105);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n127 = n90 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:232.29" *) 5'b00001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n129 = n105 + (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:236.29" *) 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n131 = n125 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:231.5" *) 10'b0000000000 : n129;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n133 = n125 & (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2818.11" *) 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n134 = n133 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2818.11" *) n127 : n90;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n135 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2818.11" *) n131 : n105;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2834:32 */
  assign n137 = n134 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2834.32" *) 5'b00001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:56 */
  assign n138 = n137[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:47 */
  assign n139 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2835.47" *) n138;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14 */
  assign n140 = n137[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14 */
  assign n141 = {n139, n140};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n142 = {n23, n141, n135};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n143 = {n23, n99};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n144 = n96 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2803.7" *) n143 : n142;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:5 */
  assign n160 = n21 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:2795.5" *) 16'b0000000000000000 : n144;
  /*# ../src/fconv16.vhd:35:13 */
  assign n190 = ffy[31:0]; // extract
  /*# ../src/fconv16.vhd:35:37 */
  assign n191 = {n190, res};
  /*# ../src/fconv16.vhd:36:20 */
  assign n194 = ffy[47:32]; // extract
  /*# ../src/fconv16.vhd:35:3 */
  (* src="../src/fconv16.vhd:35.3" *) always @(posedge clk)
    n206 <= n191;
  (* src="../src/fconv16.vhd:35.3" *) initial
    n206 = 48'b000000000000000000000000000000000000000000000000;
endmodule

