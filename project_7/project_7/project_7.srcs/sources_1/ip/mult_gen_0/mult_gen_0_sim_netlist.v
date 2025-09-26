// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Mon Oct 21 11:24:28 2024
// Host        : LAPTOP-VKMBCVU2 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Desktop/Vivado_project/project_7/project_7/project_7.srcs/sources_1/ip/mult_gen_0/mult_gen_0_sim_netlist.v
// Design      : mult_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "mult_gen_0,mult_gen_v12_0_16,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_16,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module mult_gen_0
   (CLK,
    A,
    B,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, PHASE 0.000, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [3:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [3:0]B;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [7:0]P;

  wire [3:0]A;
  wire [3:0]B;
  wire CLK;
  wire [7:0]P;
  wire [47:0]NLW_U0_PCASC_UNCONNECTED;
  wire [1:0]NLW_U0_ZERO_DETECT_UNCONNECTED;

  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "4" *) 
  (* C_B_TYPE = "1" *) 
  (* C_B_VALUE = "10000001" *) 
  (* C_B_WIDTH = "4" *) 
  (* C_CCM_IMP = "0" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_ZERO_DETECT = "0" *) 
  (* C_LATENCY = "1" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_MULT_TYPE = "0" *) 
  (* C_OUT_HIGH = "7" *) 
  (* C_OUT_LOW = "0" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* c_optimize_goal = "1" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_gen_0_mult_gen_v12_0_16 U0
       (.A(A),
        .B(B),
        .CE(1'b1),
        .CLK(CLK),
        .P(P),
        .PCASC(NLW_U0_PCASC_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .ZERO_DETECT(NLW_U0_ZERO_DETECT_UNCONNECTED[1:0]));
endmodule

(* C_A_TYPE = "1" *) (* C_A_WIDTH = "4" *) (* C_B_TYPE = "1" *) 
(* C_B_VALUE = "10000001" *) (* C_B_WIDTH = "4" *) (* C_CCM_IMP = "0" *) 
(* C_CE_OVERRIDES_SCLR = "0" *) (* C_HAS_CE = "0" *) (* C_HAS_SCLR = "0" *) 
(* C_HAS_ZERO_DETECT = "0" *) (* C_LATENCY = "1" *) (* C_MODEL_TYPE = "0" *) 
(* C_MULT_TYPE = "0" *) (* C_OPTIMIZE_GOAL = "1" *) (* C_OUT_HIGH = "7" *) 
(* C_OUT_LOW = "0" *) (* C_ROUND_OUTPUT = "0" *) (* C_ROUND_PT = "0" *) 
(* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "artix7" *) (* ORIG_REF_NAME = "mult_gen_v12_0_16" *) 
(* downgradeipidentifiedwarnings = "yes" *) 
module mult_gen_0_mult_gen_v12_0_16
   (CLK,
    A,
    B,
    CE,
    SCLR,
    ZERO_DETECT,
    P,
    PCASC);
  input CLK;
  input [3:0]A;
  input [3:0]B;
  input CE;
  input SCLR;
  output [1:0]ZERO_DETECT;
  output [7:0]P;
  output [47:0]PCASC;

  wire \<const0> ;
  wire [3:0]A;
  wire [3:0]B;
  wire CLK;
  wire [7:0]P;
  wire [47:0]NLW_i_mult_PCASC_UNCONNECTED;
  wire [1:0]NLW_i_mult_ZERO_DETECT_UNCONNECTED;

  assign PCASC[47] = \<const0> ;
  assign PCASC[46] = \<const0> ;
  assign PCASC[45] = \<const0> ;
  assign PCASC[44] = \<const0> ;
  assign PCASC[43] = \<const0> ;
  assign PCASC[42] = \<const0> ;
  assign PCASC[41] = \<const0> ;
  assign PCASC[40] = \<const0> ;
  assign PCASC[39] = \<const0> ;
  assign PCASC[38] = \<const0> ;
  assign PCASC[37] = \<const0> ;
  assign PCASC[36] = \<const0> ;
  assign PCASC[35] = \<const0> ;
  assign PCASC[34] = \<const0> ;
  assign PCASC[33] = \<const0> ;
  assign PCASC[32] = \<const0> ;
  assign PCASC[31] = \<const0> ;
  assign PCASC[30] = \<const0> ;
  assign PCASC[29] = \<const0> ;
  assign PCASC[28] = \<const0> ;
  assign PCASC[27] = \<const0> ;
  assign PCASC[26] = \<const0> ;
  assign PCASC[25] = \<const0> ;
  assign PCASC[24] = \<const0> ;
  assign PCASC[23] = \<const0> ;
  assign PCASC[22] = \<const0> ;
  assign PCASC[21] = \<const0> ;
  assign PCASC[20] = \<const0> ;
  assign PCASC[19] = \<const0> ;
  assign PCASC[18] = \<const0> ;
  assign PCASC[17] = \<const0> ;
  assign PCASC[16] = \<const0> ;
  assign PCASC[15] = \<const0> ;
  assign PCASC[14] = \<const0> ;
  assign PCASC[13] = \<const0> ;
  assign PCASC[12] = \<const0> ;
  assign PCASC[11] = \<const0> ;
  assign PCASC[10] = \<const0> ;
  assign PCASC[9] = \<const0> ;
  assign PCASC[8] = \<const0> ;
  assign PCASC[7] = \<const0> ;
  assign PCASC[6] = \<const0> ;
  assign PCASC[5] = \<const0> ;
  assign PCASC[4] = \<const0> ;
  assign PCASC[3] = \<const0> ;
  assign PCASC[2] = \<const0> ;
  assign PCASC[1] = \<const0> ;
  assign PCASC[0] = \<const0> ;
  assign ZERO_DETECT[1] = \<const0> ;
  assign ZERO_DETECT[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_A_TYPE = "1" *) 
  (* C_A_WIDTH = "4" *) 
  (* C_B_TYPE = "1" *) 
  (* C_B_VALUE = "10000001" *) 
  (* C_B_WIDTH = "4" *) 
  (* C_CCM_IMP = "0" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_ZERO_DETECT = "0" *) 
  (* C_LATENCY = "1" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_MULT_TYPE = "0" *) 
  (* C_OUT_HIGH = "7" *) 
  (* C_OUT_LOW = "0" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* c_optimize_goal = "1" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  mult_gen_0_mult_gen_v12_0_16_viv i_mult
       (.A(A),
        .B(B),
        .CE(1'b0),
        .CLK(CLK),
        .P(P),
        .PCASC(NLW_i_mult_PCASC_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .ZERO_DETECT(NLW_i_mult_ZERO_DETECT_UNCONNECTED[1:0]));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2019.1"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
HPMPLvpmoX7LOmPj78BMT9X1rCnPz6PdhVGZQ307N9haGfAdMGVirvGR3e0Glyn2ieoWqXA6qOQL
t0xn28+h0g==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
Nxv/BnutRgdmHnLyK7kvDGjm7WGfFKW2mxQ6xUKF14zS4ziz5pSV0ueW4VqAzUyEPsErIAEuyV6F
m5KCqRBB197Q2NbZa7O7tdAqboX6tPAJzbB6u4U/MmNS1AQcSgtfj5srMbdBzDa5pR4V3HrI0MRj
0xhV1BWf725FYPP4av0=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
F5KGJgEDQsX2btdjtRUlSmNtuyodIhGXEa3/AXv1Y7qgSO8gknBfiqj5HcIaVA9b4npQpDnNcmq+
1ONAqLeLhdOm9TES+GsTAkh/lClvl89bzfqgOV33iqwQHYIHwSsWMRXT9JSUx+YWu+g6xKpT1Ycn
8BCPsq4QUJIqL6W16fheEHB/lkMgnespIWEYJJG6R6zvv2zG8GiU6cG8zHrRjdvAj8kOkhmiMvSd
YjGXJSMfjw7ojCPSUF+nb6WWhUEmoMA/6lgSVaXRm00YHSZ09k7rKTJWSXFSpTmkL2WOsQhNS0ek
jdTK2KF5K6z2YOK4zkfHgZ+fB0KJyANaLLJH/Q==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lFuQXeJ0hi7qnIKAR+37XCSOwp8bGLukonngcICceOVpL87+rxvhP5TyNJ/zXpAWDF0BaRYlGr7d
isPiUStrvUthNyOqCr4vFZyhCdY8n+Mrv3OCvLoLQSarxVXbaKbXb0tPsXJCUdXTrCt9mr5x0Nda
6DAI8FBPlFMAiqnFXnYMwlUiSlkNWUpInuNw7+1eD8kUdckEUV1PDwZ0yjpFqMokMH9oJjN6z0Yy
65D8Tqo288ZMfZQuIimjski+X6EK157XbpyuoZIuYLJ7j6oaATdintgfZpgGzVvhCZtMbx6/SJtR
efW5vLBGiGs7rPBPE2T8fosHGOvmeC9QBSj8Ww==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2019_02", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q8VVvHzTNgU3tZr4+8ia7ylST+kbNPWskONHDOT1dTkB7cHZIAWyzXpQZPuEgk2wJq21PoqmVlG9
t08IYzkfC8vYQ2LRf2Co3SXc7p3gF2OFMC68J9Nf9D+/PXJCJy3QO4H8oO39l6bn8c56K2ARnK0R
mMIALbCWSBDGCWGQmXWZJ+xmDGs1KgTeiSW3bZRftWJ6K8l8BhMit8BLOY2Mi3jJ0WRhN8kKd6JT
D4NU1jTZT6jEtmI7Gnj/AXG6auTqDPHsVQzf+ZzBsLTfw83CFoO70xM997L5cZXlqz8fEDmxezkr
wWxPwJbJeVkRV3tUxlo2Bs2x1uVkXQeNVMI8jg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
oUeTLA0HA2uKORUHo1HidNC3lw54gxwlLUkv28qRPv1pz7AEVUbIJ7wsyu2Scju+EkC2Ivi8HbBn
jxkeqRDTAwAbAqIKnY3AdyfojN9Hb8SMLcLnpWLLCpb6E0vwA09r7uqKRZ8wYAgT9CPFvzpQ3zKt
9DTLgQ3rZtFxx2nfCug=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Fayrlym1l14Y48yZ195XboT9ZQmp/mAzUyHby3Y9qJTzDF+m6mRQ/ZbebObo8bu4VAm45JeETPx1
YI4UZNOK4IqKv0BZsAlzUfAYAmqmkmIJYbn2gWUCwXyKX5AoA4ONnlxEHxzZhqtsmEXvxwTEs25/
R7iLzeoMfmwwNHgPNQkteiR4zDlB76CYmgu6EOSUX5Nnitq1oh7qRuU8WqWN7lLfgIC6T7qNHwGD
RPze2yiP06fSG45jPrOn2fvBX9SRbUXjNtiFgmqim4anwJU46v7y3ubit/I6giZhz5PJMZfkDaFX
ag+uCMq4Q8ZEolqMBmjUjat86BdVd4Nmr0yUaA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kIpxh3qIIkWUg8aLJSPKvKhKTPFH7T8fisti5RtNaftS7xh3KDsGLYnF1lYhH2RVXgzbdaVqvtED
5QJazVo6wUFI91xgFeOR5jX+Ny5UBUX2MngsK+UZyZg5+EdtSiDtiJNtQqgjq1Rn+XQCGF3xP80n
7YvuVMbgRHCAfWrWw7ZJ7Y3raRzeIkx+koPFio7XnC+QdRJ0ItO1YtQgF4Sg1Ihr5TH8/RrNn903
kPa+anH9spo3SFCf2Ts11UXAGLdIBmOLMtEAKjjCUbtmjGSeSc0gn2q2I+xRTFcegLevlr/iuLTw
3lFndBAoW40xOiCDjWZ6Rz7J+jZhsRl3D0Bhwg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
c9ZPDnyu3OHdP188gs3subTHo4rtsEeJPjx8wkamURVUaCbu7fc35kGcc0vC9hTg9oJqQPc3pW8o
Khw7obC+SZaGtT8xzLwTxxhO62t8xW4lbTL5LUMWX5Meof9QikrGBmD2EyLVKWYTIHc8fiCZ9paJ
xinM6/Comt2CF66M/Bu3vt+UrGVBi9llFioVqaE6ZglHk8i37WCF8Dr9IF2Tm8F8glJRtEypU4YZ
q0ERwkyuYyP0GEV7OKuwxmSo5vSEjavn2NpQfzDhO9p9aioC0weJoZMirn14miK65J9RTuTkJKTS
B/rfEaleS1TX8BnxOfJLC6rHHa085IuEZJH10g==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ZCXSGv7QI7ZEayvcuELfVnVk4/iu+zbjwMn+jkQQurGR4eXzXT0ky2EGisku+HG+TX2NplVir0C6
RbYR6KyA2wS7RYu2XFAiamE7eIdt+eYyUS2mMq+qvy5WQEt20JloXKKv/vpm+iGC4PrOkK0hD/WO
d53WVkJ8GkL+ebCAqJ54GAyaq3avbiK1zvHi04ZIbbXKf77Psf5+TfluI0z3NwGfvdVhZTHyuCc2
aUGGn5oiQPTCcnoXt1n7G02mywTCLu7+RzBwN7kqR5YWKx7Oidvxosl2zwkLAUoX/k1DTCJhXc6I
/EVKtXrMkByKUv/uQFuCKRVPIor1phwlZ364xA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 17136)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
