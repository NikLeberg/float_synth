module fconv16_base
  (input  clk,
   input  [15:0] a,
   output [15:0] y);
  wire [15:0] res;
  reg [47:0] ffy;
  wire n19;
  wire n21;
  wire [15:0] n22;
  wire n25;
  wire n26;
  wire [4:0] n28;
  wire n29;
  wire n30;
  wire [4:0] n32;
  wire n33;
  wire n34;
  wire [4:0] n36;
  wire n37;
  wire n38;
  wire [4:0] n40;
  wire n41;
  wire n42;
  wire [4:0] n44;
  wire n45;
  wire n46;
  wire [4:0] n48;
  wire n49;
  wire n50;
  wire [4:0] n52;
  wire n53;
  wire n54;
  wire [4:0] n56;
  wire n57;
  wire n58;
  wire [4:0] n60;
  wire n61;
  wire n62;
  wire [4:0] n64;
  wire n65;
  wire n66;
  wire [4:0] n68;
  wire n69;
  wire n70;
  wire [4:0] n72;
  wire n73;
  wire n74;
  wire [4:0] n76;
  wire n77;
  wire n78;
  wire [4:0] n80;
  wire n81;
  wire n82;
  wire [4:0] n84;
  wire n85;
  wire n86;
  wire [4:0] n88;
  wire [7:0] n91;
  wire n94;
  localparam [15:0] n96 = 16'b0111110000000000;
  wire [14:0] n97;
  wire [31:0] n98;
  wire [31:0] n100;
  wire [30:0] n101;
  wire [15:0] n102;
  wire [9:0] n103;
  wire n123;
  wire [4:0] n125;
  wire [9:0] n127;
  wire [9:0] n129;
  wire [4:0] n130;
  wire n131;
  wire [9:0] n132;
  wire [4:0] n134;
  wire n135;
  wire n136;
  wire [3:0] n137;
  wire [4:0] n138;
  wire [15:0] n139;
  wire [15:0] n140;
  wire [15:0] n141;
  wire [15:0] n157;
  wire [31:0] n187;
  wire [47:0] n188;
  wire [15:0] n191;
  reg [47:0] n203;
  assign y = n191; //(module output)
  /*# ../src/fconv16.vhd:30:10 */
  assign res = n157; // (signal)
  /*# ../src/fconv16.vhd:31:10 */
  always @*
    ffy = n203; // (isignal)
  initial
    ffy = 48'b000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:17 */
  assign n19 = a == 16'b0000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2799:27 */
  assign n21 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2800:27 */
  assign n22 = $signed(a) >= 0 ? a : -a;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n25 = n22[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n26 = n25 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n28 = n26 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n29 = n22[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n30 = n29 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n32 = n30 ? 5'b00001 : n28;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n33 = n22[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n34 = n33 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n36 = n34 ? 5'b00010 : n32;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n37 = n22[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n38 = n37 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n40 = n38 ? 5'b00011 : n36;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n41 = n22[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n42 = n41 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n44 = n42 ? 5'b00100 : n40;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n45 = n22[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n46 = n45 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n48 = n46 ? 5'b00101 : n44;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n49 = n22[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n50 = n49 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n52 = n50 ? 5'b00110 : n48;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n53 = n22[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n54 = n53 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n56 = n54 ? 5'b00111 : n52;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n57 = n22[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n58 = n57 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n60 = n58 ? 5'b01000 : n56;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n61 = n22[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n62 = n61 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n64 = n62 ? 5'b01001 : n60;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n65 = n22[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n66 = n65 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n68 = n66 ? 5'b01010 : n64;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n69 = n22[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n70 = n69 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n72 = n70 ? 5'b01011 : n68;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n73 = n22[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n74 = n73 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n76 = n74 ? 5'b01100 : n72;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n77 = n22[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n78 = n77 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n80 = n78 ? 5'b01101 : n76;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n81 = n22[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n82 = n81 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n84 = n82 ? 5'b01110 : n80;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n85 = n22[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n86 = n85 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n88 = n86 ? 5'b01111 : n84;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:16 */
  assign n91 = {{3{n88[4]}}, n88}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:16 */
  assign n94 = $unsigned(n91) > $unsigned(8'b00001111);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2773:14 */
  assign n97 = n96[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:54 */
  assign n98 = {{27{n88[4]}}, n88}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:53 */
  assign n100 = 32'b00000000000000000000000000001111 - n98;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:41 */
  assign n101 = n100[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:20 */
  assign n102 = n22 << n101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2811:28 */
  assign n103 = n102[14:5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n123 = &(n103);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n125 = n88 + 5'b00001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n127 = n103 + 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n129 = n123 ? 10'b0000000000 : n127;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n130 = n131 ? n125 : n88;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n131 = n123 & 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n132 = 1'b0 ? n129 : n103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2834:32 */
  assign n134 = n130 - 5'b00001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:56 */
  assign n135 = n134[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:47 */
  assign n136 = ~n135;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14 */
  assign n137 = n134[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14 */
  assign n138 = {n136, n137};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n139 = {n21, n138, n132};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n140 = {n21, n97};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n141 = n94 ? n140 : n139;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:5 */
  assign n157 = n19 ? 16'b0000000000000000 : n141;
  /*# ../src/fconv16.vhd:35:13 */
  assign n187 = ffy[31:0]; // extract
  /*# ../src/fconv16.vhd:35:37 */
  assign n188 = {n187, res};
  /*# ../src/fconv16.vhd:36:20 */
  assign n191 = ffy[47:32]; // extract
  /*# ../src/fconv16.vhd:35:3 */
  always @(posedge clk)
    n203 <= n188;
  initial
    n203 = 48'b000000000000000000000000000000000000000000000000;
endmodule

