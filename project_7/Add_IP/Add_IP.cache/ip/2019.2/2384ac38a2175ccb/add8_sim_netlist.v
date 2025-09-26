// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Mon Oct  3 16:47:07 2022
// Host        : DESKTOP-6DMCJ9K running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ add8_sim_netlist.v
// Design      : add8
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "add8,c_addsub_v12_0_14,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_addsub_v12_0_14,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_addsub_v12_0_14 U0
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
(* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "artix7" *) (* downgradeipidentifiedwarnings = "yes" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_addsub_v12_0_14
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_addsub_v12_0_14_viv xst_addsub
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
d3X9INSOgoOuYOb5F2QZxmpC57AiIgiCL7LRqtFEWyBi3asiyIj4CC/z8ENOogLJXIuSKjBwqBoi
7SwJh59MFVhscdg2D/nojuIJqc990/71TNkQBnvUZcx8zKRAk/ZCdRZFj17QU5DWCk0+AknjsTam
zKx7d7JOaS6p16f2EeH53r9/mY0jx3b10e1aaPUp1pMJUxVPJB1JYffDsP21Hpf8l7ojThNtd/GC
J+Bx9wH1LNQZjW+v/p1140q5P18OJA5c8z1n5ok5ArZM0dK3VwGb1Lk5g5eJqURYYDau/YO0Whm+
l9CdhOvmG4C/DlON7NR6vJUMPh8Glsav3AEIng==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
i+/zB0HJ0Ary8djHyWLM9HsmiIuoskgixwboFio8MBCQXJT6HiIvnETzCZwisnL/Mu5h4JCgatZ6
kFkZ6GXRF77x7kxruNZSNDexOV52Fh1cUF1juhobibn8kpKRf9ChiypmmPydTSWNnb5TAKfjQqss
dQbdD+F29R4Xx/S/11Hf2ISDxxfznvahV6OFbgUKlE/7OVnpHMBkD8P8xq4SGI2kt4xb1zvxNB+G
//xInZpF8Imj+zeZAF3wOGdv/M6wiws+aPUzXULA1UscfaW00exq8G6XwcfnOYVZ6ZW05HrKwfYy
PGps47F6f5oB76HL0RL7jRFWNyphuFSSeSpW3w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 8544)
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
