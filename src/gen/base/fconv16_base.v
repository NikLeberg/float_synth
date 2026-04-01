module fconv16_base
  (input  clk,
   input  [15:0] a,
   output [15:0] y);
  reg [15:0] res;
  reg [47:0] ffy;
  wire n20;
  wire n22;
  wire [15:0] n23;
  wire n26;
  wire n27;
  wire [4:0] n29;
  wire n30;
  wire n31;
  wire [4:0] n33;
  wire n34;
  wire n35;
  wire [4:0] n37;
  wire n38;
  wire n39;
  wire [4:0] n41;
  wire n42;
  wire n43;
  wire [4:0] n45;
  wire n46;
  wire n47;
  wire [4:0] n49;
  wire n50;
  wire n51;
  wire [4:0] n53;
  wire n54;
  wire n55;
  wire [4:0] n57;
  wire n58;
  wire n59;
  wire [4:0] n61;
  wire n62;
  wire n63;
  wire [4:0] n65;
  wire n66;
  wire n67;
  wire [4:0] n69;
  wire n70;
  wire n71;
  wire [4:0] n73;
  wire n74;
  wire n75;
  wire [4:0] n77;
  wire n78;
  wire n79;
  wire [4:0] n81;
  wire n82;
  wire n83;
  wire [4:0] n85;
  wire n86;
  wire n87;
  wire [4:0] n89;
  wire [7:0] n92;
  wire n95;
  localparam [15:0] n97 = 16'b0111110000000000;
  wire [14:0] n98;
  wire [31:0] n99;
  wire [31:0] n101;
  wire [30:0] n102;
  wire [15:0] n103;
  wire [9:0] n104;
  wire n124;
  wire [4:0] n126;
  wire [9:0] n128;
  wire [9:0] n130;
  wire [4:0] n131;
  wire n132;
  wire [9:0] n133;
  wire [4:0] n135;
  wire n136;
  wire n137;
  wire [3:0] n138;
  wire [4:0] n139;
  wire [15:0] n140;
  wire [15:0] n141;
  wire [15:0] n142;
  wire [15:0] n158;
  wire [31:0] n188;
  wire [47:0] n189;
  wire [15:0] n192;
  reg [47:0] n204;
  assign y = n192; //(module output)
  /*# ../src/fconv16.vhd:30:10 */
  always @*
    res = n158; // (isignal)
  initial
    res = 16'b0000000000000000;
  /*# ../src/fconv16.vhd:31:10 */
  always @*
    ffy = n204; // (isignal)
  initial
    ffy = 48'b000000000000000000000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:17 */
  assign n20 = a == 16'b0000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2799:27 */
  assign n22 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2800:27 */
  assign n23 = $signed(a) >= 0 ? a : -a;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n26 = n23[0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n27 = n26 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n29 = n27 ? 5'b00000 : 5'b11111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n30 = n23[1]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n31 = n30 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n33 = n31 ? 5'b00001 : n29;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n34 = n23[2]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n35 = n34 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n37 = n35 ? 5'b00010 : n33;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n38 = n23[3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n39 = n38 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n41 = n39 ? 5'b00011 : n37;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n42 = n23[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n43 = n42 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n45 = n43 ? 5'b00100 : n41;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n46 = n23[5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n47 = n46 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n49 = n47 ? 5'b00101 : n45;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n50 = n23[6]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n51 = n50 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n53 = n51 ? 5'b00110 : n49;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n54 = n23[7]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n55 = n54 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n57 = n55 ? 5'b00111 : n53;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n58 = n23[8]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n59 = n58 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n61 = n59 ? 5'b01000 : n57;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n62 = n23[9]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n63 = n62 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n65 = n63 ? 5'b01001 : n61;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n66 = n23[10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n67 = n66 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n69 = n67 ? 5'b01010 : n65;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n70 = n23[11]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n71 = n70 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n73 = n71 ? 5'b01011 : n69;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n74 = n23[12]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n75 = n74 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n77 = n75 ? 5'b01100 : n73;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n78 = n23[13]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n79 = n78 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n81 = n79 ? 5'b01101 : n77;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n82 = n23[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n83 = n82 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n85 = n83 ? 5'b01110 : n81;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n86 = n23[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n87 = n86 == 1'b1;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:28 */
  assign n89 = n87 ? 5'b01111 : n85;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2802:16 */
  assign n92 = {{3{n89[4]}}, n89}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:16 */
  assign n95 = $unsigned(n92) > $unsigned(8'b00001111);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2773:14 */
  assign n98 = n97[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:54 */
  assign n99 = {{27{n89[4]}}, n89}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:53 */
  assign n101 = 32'b00000000000000000000000000001111 - n99;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:41 */
  assign n102 = n101[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2809:20 */
  assign n103 = n23 << n102;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2811:28 */
  assign n104 = n103[14:5]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:8 */
  assign n124 = &(n104);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:232:29 */
  assign n126 = n89 + 5'b00001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:236:29 */
  assign n128 = n104 + 10'b0000000001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:231:5 */
  assign n130 = n124 ? 10'b0000000000 : n128;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n131 = n132 ? n126 : n89;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n132 = n124 & 1'b0;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2818:11 */
  assign n133 = 1'b0 ? n130 : n104;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2834:32 */
  assign n135 = n131 - 5'b00001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:56 */
  assign n136 = n135[4]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2835:47 */
  assign n137 = ~n136;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14 */
  assign n138 = n135[3:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2781:14 */
  assign n139 = {n137, n138};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n140 = {n22, n139, n133};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n141 = {n22, n98};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2803:7 */
  assign n142 = n95 ? n141 : n140;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:2795:5 */
  assign n158 = n20 ? 16'b0000000000000000 : n142;
  /*# ../src/fconv16.vhd:35:13 */
  assign n188 = ffy[31:0]; // extract
  /*# ../src/fconv16.vhd:35:37 */
  assign n189 = {n188, res};
  /*# ../src/fconv16.vhd:36:20 */
  assign n192 = ffy[47:32]; // extract
  /*# ../src/fconv16.vhd:35:3 */
  always @(posedge clk)
    n204 <= n189;
  initial
    n204 = 48'b000000000000000000000000000000000000000000000000;
endmodule

