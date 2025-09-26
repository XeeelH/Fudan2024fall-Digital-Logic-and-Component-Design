// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Mon Oct  3 16:47:08 2022
// Host        : DESKTOP-6DMCJ9K running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/_SamData/Vivado2022/Codes/Add_IP/Add_IP.srcs/sources_1/ip/add8/add8_sim_netlist.v
// Design      : add8
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "add8,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module add8
   (A,
    B,
    CLK,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [7:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [7:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [8:0]S;

  wire [7:0]A;
  wire [7:0]B;
  wire CLK;
  wire [8:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_AINIT_VAL = "0" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_CE_OVERRIDES_BYPASS = "1" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* c_a_type = "0" *) 
  (* c_a_width = "8" *) 
  (* c_add_mode = "0" *) 
  (* c_b_constant = "0" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "00000000" *) 
  (* c_b_width = "8" *) 
  (* c_bypass_low = "0" *) 
  (* c_has_bypass = "0" *) 
  (* c_has_c_in = "0" *) 
  (* c_has_c_out = "0" *) 
  (* c_latency = "1" *) 
  (* c_out_width = "9" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  add8_c_addsub_v12_0_14 U0
       (.A(A),
        .ADD(1'b1),
        .B(B),
        .BYPASS(1'b0),
        .CE(1'b1),
        .CLK(CLK),
        .C_IN(1'b0),
        .C_OUT(NLW_U0_C_OUT_UNCONNECTED),
        .S(S),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule

(* C_ADD_MODE = "0" *) (* C_AINIT_VAL = "0" *) (* C_A_TYPE = "0" *) 
(* C_A_WIDTH = "8" *) (* C_BORROW_LOW = "1" *) (* C_BYPASS_LOW = "0" *) 
(* C_B_CONSTANT = "0" *) (* C_B_TYPE = "0" *) (* C_B_VALUE = "00000000" *) 
(* C_B_WIDTH = "8" *) (* C_CE_OVERRIDES_BYPASS = "1" *) (* C_CE_OVERRIDES_SCLR = "0" *) 
(* C_HAS_BYPASS = "0" *) (* C_HAS_CE = "0" *) (* C_HAS_C_IN = "0" *) 
(* C_HAS_C_OUT = "0" *) (* C_HAS_SCLR = "0" *) (* C_HAS_SINIT = "0" *) 
(* C_HAS_SSET = "0" *) (* C_IMPLEMENTATION = "0" *) (* C_LATENCY = "1" *) 
(* C_OUT_WIDTH = "9" *) (* C_SCLR_OVERRIDES_SSET = "1" *) (* C_SINIT_VAL = "0" *) 
(* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "artix7" *) (* ORIG_REF_NAME = "c_addsub_v12_0_14" *) 
(* downgradeipidentifiedwarnings = "yes" *) 
module add8_c_addsub_v12_0_14
   (A,
    B,
    CLK,
    ADD,
    C_IN,
    CE,
    BYPASS,
    SCLR,
    SSET,
    SINIT,
    C_OUT,
    S);
  input [7:0]A;
  input [7:0]B;
  input CLK;
  input ADD;
  input C_IN;
  input CE;
  input BYPASS;
  input SCLR;
  input SSET;
  input SINIT;
  output C_OUT;
  output [8:0]S;

  wire \<const0> ;
  wire [7:0]A;
  wire [7:0]B;
  wire CLK;
  wire [8:0]S;
  wire NLW_xst_addsub_C_OUT_UNCONNECTED;

  assign C_OUT = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_AINIT_VAL = "0" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_CE_OVERRIDES_BYPASS = "1" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "0" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* c_a_type = "0" *) 
  (* c_a_width = "8" *) 
  (* c_add_mode = "0" *) 
  (* c_b_constant = "0" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "00000000" *) 
  (* c_b_width = "8" *) 
  (* c_bypass_low = "0" *) 
  (* c_has_bypass = "0" *) 
  (* c_has_c_in = "0" *) 
  (* c_has_c_out = "0" *) 
  (* c_latency = "1" *) 
  (* c_out_width = "9" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  add8_c_addsub_v12_0_14_viv xst_addsub
       (.A(A),
        .ADD(1'b0),
        .B(B),
        .BYPASS(1'b0),
        .CE(1'b0),
        .CLK(CLK),
        .C_IN(1'b0),
        .C_OUT(NLW_xst_addsub_C_OUT_UNCONNECTED),
        .S(S),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2019.1"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
dmmXCzwxW2FLu/vVGpJzoQ/uTl0t/oirVzDN8rGCQ/cshHIr5KZa8hMP1zjDcrW6js/9tSBuCaB1
Ioj63zjqZA==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
N9Ijk+dhcsedFOz7GhClRR68iRquy2ZzjVLVhi5GByFuPpr/oGFn021AFcKE54GT1hqizIMvWGS0
qRbWSO/aiWGT8c930WMeayc4xm2b65tzi7UyXSjcZqyZqk5spgPewfSuL0LKD5R4+zccn3yeTyAR
Cpi6LZ2KmpRW5biXvss=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
M8NGALCMec7MmW5uPCxfU8HATjWU2XqyPU8phSDe3mtyor4pgfPtg5TJdKOytKhxa+fQwJxytwzI
KPxtYmaRH/KFiGrOvm7jO78NIlt31qN95S7sMYrLxORaZ4bbNMg4RfwEB0haV15qORczgxWEpvBX
6Qukl64ihp4NiBjXt4YYGoDiNMSczgOe3tLn7UWjfPQnsJ8aMxugelO5AciSBxAdohgLMRE3cu6p
gwakO6ytq1vAR8bqHLT8g/Kdsxn72SBHYdpkba0NfEvzzheOlZY7fNuWD48V6QefMjsX1taMkmQH
m38VdXlC6Ocia7H3zT8LvNLtxrpG8zyD+UI+sg==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
I1BukTJgP0oEpI/mdw6jwrYhUTr7MTzY5G/EvfuPKQfGzYRI1qLG+aEQeclA1P65+tkbstBEIIg8
ZhiouPVaom8KwKZHBX7eLpxvNBcYVFfnJb1ES5wdcph3sgGtaYKSpspp51oYPM6ZD7DmMGdoc/Wg
JVIUuIfRpo8AnEMfkayPkbwuB0VUKpz5BXS50B+5jvgK7cFe2gUp2ckThqzKUjViVB56Swsz+IQe
l7GvtTbuNcSwapfPtNHH0bWSQStfIzPZZm1A2IZ2WCYafRPkj7uibtKNgnKgIZs1197qomgXbb+b
fDx1iikgF8snJsPchukmgxkMSQtLntwbLs6H+w==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2019_02", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
UNzBll4hVdQjkp7KJChMHZ9agdKjtTu8+3O75Phz7SpwUZ73Z533+9pCfaH7QI/cwqaVREb20HXT
ji2kU1DV7+Cwbshd08hvUBl23F60ITYS+3rluBLIFX3pzXhjjSu8HQpnxXppbCODvCiWrDLqRU/y
lcFf7B+yp5jK6vEY5xuh8is/oxSPNFwip6GSMqDnE45GU6kU+6n8FTk8pAZUNKnh3j0t6YzcwS3J
wYUhnJpEQYd7+0D/NPjEz0YFqzB8WCh70MxBRJzwdXpuRLiFzplysvw+eHjMPVeU/UPKJWuwWuwc
Bfxw0ThSXZit/SSD+BGhxjbEI9T6rh66FpqbTg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
F7AZy6dB5VKzcudhyRSKWKUbVrSs4vS9jtgDkM6KrVPs3ghP3AF2TeIDyl03EesBxeIQxHqq8thx
uVIGQN5wt92jkzGo61VyUoF2dYHY2dkK9PY4bicayI6rppCS18HnyCC5ODrTMKgOpoj+PEmghCZl
j8+i3NFWPAo6M/MAtVI=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
NQpRHEO/CEh2TWVl2zAKLb4TTDP4G4mQHrGzJeErDNbJ2L2B4iz3unsCjzHkoDagHoU9jeHYNzw1
EdgeGwokAwsWnHc0V18iEu5CZPPLrncpORhuc7qe0zJvoIFW4tgNZuIjFZI6bkrWzgxNYlkitGJ7
wQxgR+6ZenldybAjVF7d1R8FQmrEKWQ9ztmGHKMd9PfWD1VsbOoxbNA1tkQ3Suq2M9HDzUONaPQq
yMnGxLE4+4xTZZFVVFZeizNxqQcM1Y6s2MEUyS89U6rdAH95x9zDN8PGrif1SUWhpoz33cYp/IL8
acGyIWDbmuS0X+xsLC8cWcrO/MxKDk8bj12S7g==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
W2ZLxVMM2bO/6hqe8KRsBOYby+akb1JiKHhCv9fhS2DK483JVHKKDFtV5ZylpQSPfpmWVI6nDnNm
XtxOYqhOdd9wAHIVXly/nJQ3BORIgR42ZfKk3tkiYQd75XwTJmWjvIda5LTjKISy58Rg+7/yc6kX
SAKkQWzcaHy0VIrsbeLAK7Rz2vPrBQAwZijqUO1uD9pTa1ID2lBqRKOaN/lex50cPJ7PNmyesOUe
aisZi7+ubKWoKmZJmdUy4nKUk4a0FLkIqdFpmX+Bu5UVgWOF47nrEwh3c1MVRxWa1uvngQGGl026
FTa0G+nc1Q9KslAvMQ+fMbz+FbnTF3u/A9gizA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
jWubdO5RDK+gThRkOrTj3bFNO4ijY/RM/gd0f+kjzE0LFtsbiWD7F7v2OEABUizJaWBHJGB4KAFL
UzGhFDWc4ujQidXuIaPLE7lpQJlyTqneJlraZuIIm670u2Tbp8KTrF0bsRsaaj7gG+NMMY89HEuf
DX24GfU9TfjUZe52e/7PFMYtc5LSv5tFNYiv+9xVKC+DFqrt/nEtHaPWFtmm5txkvakKuB+VgOEY
xC3JNvslFUnE2nqrchl2U+KxbCdrgfVbcJOmzGQnLpOj9IjxVxy/GleT2IAeAoAZugXBqC8CkEvb
SZBnAESoRU2JJwiHfm0pzEAaaClXH/CupB+oHA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bbdFuvOLl283wFAXVQg2ljrIVqJ9KS33M+ZxdXaPQWIK1XehqOg0aRJeBQto6cexWj+KZ8VYuJZc
KeHdo+i/i33R7fLXDspNXzYV86MXnILuwSTis8omdW6aKGXMbk/DA3uMJpgKWGBOlyn6aAiA9QMI
JU/rw9FtNzZ49Z44iZ3gj77G+W4OTg7PQT4N8hS+H8rTqE/1jiVY5BW1B9UBWJJ1sXc5apTf7JPf
WqGyBaqzLfaTIfJqLoMq+GkLPM2mX5wHtbPWEh2WJv8wAM+L/cpQWozjx40cATdGnnQdtDkWEPbM
x9SiueIdHD14Fw85xUuW71mdbQpdyoorkaRaCA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 8464)
`pragma protect data_block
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
RDAmbZqgcKFzFYm+thv+T4on/q63VLBXeYCk5Q==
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
