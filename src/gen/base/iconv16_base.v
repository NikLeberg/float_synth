module iconv16_base
  (input  clk,
   input  [15:0] a,
   output [15:0] y);
  reg [15:0] res;
  reg [31:0] ffy;
  wire [4:0] n49;
  wire n50;
  wire n51;
  wire [9:0] n53;
  wire n65;
  wire n66;
  wire n67;
  wire n68;
  wire [3:0] n71;
  wire n72;
  wire n73;
  wire [3:0] n76;
  wire [3:0] n77;
  wire n78;
  wire n79;
  wire [3:0] n82;
  wire [3:0] n83;
  wire [3:0] n84;
  wire n87;
  wire n89;
  wire n90;
  wire n92;
  wire n93;
  wire n95;
  wire n97;
  wire n98;
  wire n100;
  wire n101;
  wire n103;
  wire n104;
  localparam [15:0] n106 = 16'b1111111111111111;
  wire [14:0] n107;
  wire n109;
  localparam [15:0] n111 = 16'b0000000000000000;
  wire [14:0] n112;
  wire n114;
  wire n129;
  wire n133;
  wire n134;
  wire [3:0] n135;
  wire [4:0] n136;
  wire [31:0] n137;
  localparam [15:0] n140 = 16'b0000000000000000;
  wire [31:0] n143;
  wire [9:0] n146;
  wire [4:0] n158;
  wire [15:0] n159;
  wire [18:0] n161;
  wire n164;
  wire [30:0] n165;
  wire [18:0] n166;
  wire [15:0] n167;
  wire [15:0] n170;
  wire [14:0] n180;
  wire n181;
  localparam [15:0] n183 = 16'b0000000000000000;
  wire [14:0] n184;
  wire [15:0] n185;
  wire [15:0] n186;
  wire [15:0] n187;
  wire [15:0] n188;
  wire n189;
  localparam [15:0] n191 = 16'b1111111111111111;
  wire [14:0] n192;
  wire [15:0] n193;
  wire [15:0] n194;
  wire [15:0] n195;
  wire [15:0] n196;
  wire [3:0] n197;
  wire [14:0] n206;
  reg [14:0] n207;
  wire n210;
  reg n211;
  wire [15:0] n214;
  wire [15:0] n216;
  wire [31:0] n217;
  wire [15:0] n219;
  reg [31:0] n220;
  assign y = n219; //(module output)
  /*# ../src/iconv16.vhd:30:10 */
  always @*
    res = n214; // (isignal)
  initial
    res = 16'b0000000000000000;
  /*# ../src/iconv16.vhd:31:10 */
  always @*
    ffy = n220; // (isignal)
  initial
    ffy = 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n49 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n50 = |(n49);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n51 = ~n50;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n53 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n65 = |(n53);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n66 = ~n65;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n67 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n68 = ~n67;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n71 = n68 ? 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n72 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n73 = ~n72;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n76 = n73 ? 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n77 = n66 ? n71 : n76;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n78 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n79 = ~n78;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n82 = n79 ? 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n83 = n51 ? n77 : n82;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n84 = 1'b0 ? 4'b1010 : n83;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:7 */
  assign n87 = n84 == 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:16 */
  assign n89 = n84 == 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:16 */
  assign n90 = n87 | n89;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:22 */
  assign n92 = n84 == 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:22 */
  assign n93 = n90 | n92;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:7 */
  assign n95 = n84 == 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:21 */
  assign n97 = n84 == 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:21 */
  assign n98 = n95 | n97;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:32 */
  assign n100 = n84 == 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:32 */
  assign n101 = n98 | n100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:47 */
  assign n103 = n84 == 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:47 */
  assign n104 = n101 | n103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n107 = n106[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3261:7 */
  assign n109 = n84 == 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n112 = n111[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3264:7 */
  assign n114 = n84 == 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:305:42 */
  assign n129 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:308:41 */
  assign n133 = a[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:308:32 */
  assign n134 = ~n133;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:298:14 */
  assign n135 = a[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:298:14 */
  assign n136 = {n134, n135};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:309:32 */
  assign n137 = {{27{n136[4]}}, n136}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:313:47 */
  assign n143 = 32'b00000000000000000000000000001110 - n137;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:319:30 */
  assign n146 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:295:14 */
  assign n158 = n140[4:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:295:14 */
  assign n159 = {1'b1, n146, n158};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:321:25 */
  assign n161 = {n159, 3'b000};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:322:14 */
  assign n164 = $signed(n143) < $signed(32'b00000000000000000000000000000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:325:46 */
  assign n165 = n143[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:325:21 */
  assign n166 = n161 >> n165;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:326:32 */
  assign n167 = n166[18:3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:322:5 */
  assign n170 = n164 ? 16'b1111111111111111 : n167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3276:60 */
  assign n180 = n170[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3280:18 */
  assign n181 = n170[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n184 = n183[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n185 = {1'b0, n180};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3284:23 */
  assign n186 = -n185;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3280:11 */
  assign n187 = {1'b1, n184};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3280:11 */
  assign n188 = n181 ? n187 : n186;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3287:18 */
  assign n189 = n170[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n192 = n191[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3287:11 */
  assign n193 = {1'b0, n192};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n194 = {1'b0, n180};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3287:11 */
  assign n195 = n189 ? n193 : n194;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3277:9 */
  assign n196 = n129 ? n188 : n195;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3256:5 */
  assign n197 = {n114, n109, n104, n93};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3277:9 */
  assign n206 = n196[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3256:5 */
  always @*
    case (n197)
      4'b1000: n207 = n112;
      4'b0100: n207 = n107;
      4'b0010: n207 = 15'b000000000000000;
      4'b0001: n207 = 15'bX;
      default: n207 = n206;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3277:9 */
  assign n210 = n196[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3256:5 */
  always @*
    case (n197)
      4'b1000: n211 = 1'b1;
      4'b0100: n211 = 1'b0;
      4'b0010: n211 = 1'b0;
      4'b0001: n211 = 1'bX;
      default: n211 = n210;
    endcase
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n214 = {n211, n207};
  /*# ../src/iconv16.vhd:35:13 */
  assign n216 = ffy[15:0]; // extract
  /*# ../src/iconv16.vhd:35:37 */
  assign n217 = {n216, res};
  /*# ../src/iconv16.vhd:36:30 */
  assign n219 = ffy[31:16]; // extract
  /*# ../src/iconv16.vhd:35:3 */
  always @(posedge clk)
    n220 <= n217;
  initial
    n220 = 32'b00000000000000000000000000000000;
endmodule

