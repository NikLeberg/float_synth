module iconv16_base
  (input  clk,
   input  [15:0] a,
   output [15:0] y);
  (* src="../src/iconv16.vhd:30.10" *) reg [15:0] res;
  (* src="../src/iconv16.vhd:31.10" *) reg [31:0] ffy;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.37" *) wire [4:0] n49;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) wire n50;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) wire n51;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.26" *) wire [9:0] n53;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) wire n65;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) wire n66;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.15" *) wire n67;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) wire n68;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) wire [3:0] n71;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.15" *) wire n72;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) wire n73;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) wire [3:0] n76;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) wire [3:0] n77;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.13" *) wire n78;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) wire n79;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) wire [3:0] n82;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) wire [3:0] n83;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) wire [3:0] n84;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.7" *) wire n87;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.16" *) wire n89;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.16" *) wire n90;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.22" *) wire n92;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.22" *) wire n93;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.7" *) wire n95;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.21" *) wire n97;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.21" *) wire n98;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.32" *) wire n100;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.32" *) wire n101;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.47" *) wire n103;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.47" *) wire n104;
  localparam [15:0] n106 = 16'b1111111111111111;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [14:0] n107;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3261.7" *) wire n109;
  localparam [15:0] n111 = 16'b0000000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [14:0] n112;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3264.7" *) wire n114;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:305.42" *) wire n129;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:308.41" *) wire n133;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:308.32" *) wire n134;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:298.14" *) wire [3:0] n135;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:298.14" *) wire [4:0] n136;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:309.32" *) wire [31:0] n137;
  localparam [15:0] n140 = 16'b0000000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:313.47" *) wire [31:0] n143;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:319.30" *) wire [9:0] n146;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:295.14" *) wire [4:0] n158;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:295.14" *) wire [15:0] n159;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:321.25" *) wire [18:0] n161;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:322.14" *) wire n164;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:325.46" *) wire [30:0] n165;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:325.21" *) wire [18:0] n166;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:326.32" *) wire [15:0] n167;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:322.5" *) wire [15:0] n170;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3276.60" *) wire [14:0] n180;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3280.18" *) wire n181;
  localparam [15:0] n183 = 16'b0000000000000000;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [14:0] n184;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [15:0] n185;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3284.23" *) wire [15:0] n186;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3280.11" *) wire [15:0] n187;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3280.11" *) wire [15:0] n188;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3287.18" *) wire n189;
  localparam [15:0] n191 = 16'b1111111111111111;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [14:0] n192;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3287.11" *) wire [15:0] n193;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [15:0] n194;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3287.11" *) wire [15:0] n195;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3277.9" *) wire [15:0] n196;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3256.5" *) wire [3:0] n197;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3277.9" *) wire [14:0] n206;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3256.5" *) reg [14:0] n207;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3277.9" *) wire n210;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3256.5" *) reg n211;
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3253.14" *) wire [15:0] n214;
  (* src="../src/iconv16.vhd:35.13" *) wire [15:0] n216;
  (* src="../src/iconv16.vhd:35.37" *) wire [31:0] n217;
  (* src="../src/iconv16.vhd:36.30" *) wire [15:0] n219;
  (* src="../src/iconv16.vhd:35.3" *) reg [31:0] n220;
  assign y = n219; //(module output)
  /*# ../src/iconv16.vhd:30:10 */
  (* src="../src/iconv16.vhd:30.10" *) always @*
    res = n214; // (isignal)
  (* src="../src/iconv16.vhd:30.10" *) initial
    res = 16'b0000000000000000;
  /*# ../src/iconv16.vhd:31:10 */
  (* src="../src/iconv16.vhd:31.10" *) always @*
    ffy = n220; // (isignal)
  (* src="../src/iconv16.vhd:31.10" *) initial
    ffy = 32'b00000000000000000000000000000000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:37 */
  assign n49 = a[14:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:11 */
  assign n50 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.11" *) (n49);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:607:7 */
  assign n51 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:607.7" *) n50;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:26 */
  assign n53 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:10 */
  assign n65 = |(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.10" *) (n53);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:609:9 */
  assign n66 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:609.9" *) n65;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:15 */
  assign n67 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:32 */
  assign n68 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.32" *) n67;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:610:9 */
  assign n71 = n68 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:610.9" *) 4'b0110 : 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:15 */
  assign n72 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:32 */
  assign n73 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.32" *) n72;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:616:9 */
  assign n76 = n73 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:616.9" *) 4'b0111 : 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:608:7 */
  assign n77 = n66 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:608.7" *) n71 : n76;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:13 */
  assign n78 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:30 */
  assign n79 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.30" *) n78;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:623:7 */
  assign n82 = n79 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:623.7" *) 4'b1000 : 4'b0011;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:606:5 */
  assign n83 = n51 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:606.5" *) n77 : n82;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:586:5 */
  assign n84 = 1'b0 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:586.5" *) 4'b1010 : n83;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:7 */
  assign n87 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.7" *) 4'b1010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:16 */
  assign n89 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.16" *) 4'b0000;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:16 */
  assign n90 = n87 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.16" *) n89;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:22 */
  assign n92 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.22" *) 4'b0001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3257:22 */
  assign n93 = n90 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3257.22" *) n92;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:7 */
  assign n95 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.7" *) 4'b0110;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:21 */
  assign n97 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.21" *) 4'b0101;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:21 */
  assign n98 = n95 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.21" *) n97;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:32 */
  assign n100 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.32" *) 4'b0111;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:32 */
  assign n101 = n98 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.32" *) n100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:47 */
  assign n103 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.47" *) 4'b0100;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3259:47 */
  assign n104 = n101 | (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3259.47" *) n103;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n107 = n106[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3261:7 */
  assign n109 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3261.7" *) 4'b1001;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n112 = n111[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3264:7 */
  assign n114 = n84 == (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3264.7" *) 4'b0010;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:305:42 */
  assign n129 = a[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:308:41 */
  assign n133 = a[14]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:308:32 */
  assign n134 = ~(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:308.32" *) n133;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:298:14 */
  assign n135 = a[13:10]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:298:14 */
  assign n136 = {n134, n135};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:309:32 */
  assign n137 = {{27{n136[4]}}, n136}; // sext
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:313:47 */
  assign n143 = 32'b00000000000000000000000000001110 - (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:313.47" *) n137;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:319:30 */
  assign n146 = a[9:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:295:14 */
  assign n158 = n140[4:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:295:14 */
  assign n159 = {1'b1, n146, n158};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:321:25 */
  assign n161 = {n159, 3'b000};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:322:14 */
  assign n164 = $signed(n143) < (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:322.14" *) $signed(32'b00000000000000000000000000000000);
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:325:46 */
  assign n165 = n143[30:0];  // trunc
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:325:21 */
  assign n166 = n161 >> (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:325.21" *) n165;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:326:32 */
  assign n167 = n166[18:3]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:322:5 */
  assign n170 = n164 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:322.5" *) 16'b1111111111111111 : n167;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3276:60 */
  assign n180 = n170[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3280:18 */
  assign n181 = n170[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n184 = n183[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n185 = {1'b0, n180};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3284:23 */
  assign n186 = -(* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3284.23" *) n185;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3280:11 */
  assign n187 = {1'b1, n184};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3280:11 */
  assign n188 = n181 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3280.11" *) n187 : n186;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3287:18 */
  assign n189 = n170[15]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n192 = n191[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3287:11 */
  assign n193 = {1'b0, n192};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3253:14 */
  assign n194 = {1'b0, n180};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3287:11 */
  assign n195 = n189 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3287.11" *) n193 : n194;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3277:9 */
  assign n196 = n129 ? (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3277.9" *) n188 : n195;
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3256:5 */
  assign n197 = {n114, n109, n104, n93};
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3277:9 */
  assign n206 = n196[14:0]; // extract
  /*# ../../src/ieee2008/float_generic_pkg-body.vhdl:3256:5 */
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3256.5" *) always @*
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
  (* src="../../src/ieee2008/float_generic_pkg-body.vhdl:3256.5" *) always @*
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
  (* src="../src/iconv16.vhd:35.3" *) always @(posedge clk)
    n220 <= n217;
  (* src="../src/iconv16.vhd:35.3" *) initial
    n220 = 32'b00000000000000000000000000000000;
endmodule

