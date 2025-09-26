// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Mon Oct 21 11:24:28 2024
// Host        : LAPTOP-VKMBCVU2 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ mult_gen_0_sim_netlist.v
// Design      : mult_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "mult_gen_0,mult_gen_v12_0_16,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mult_gen_v12_0_16,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mult_gen_v12_0_16 U0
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
(* C_VERBOSITY = "0" *) (* C_XDEVICEFAMILY = "artix7" *) (* downgradeipidentifiedwarnings = "yes" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mult_gen_v12_0_16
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mult_gen_v12_0_16_viv i_mult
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
hBMj8IOIMRQIRYrm8yH0hOHdnnzd6lVwcH3LYhvVMX+Jx7xlXow3Q7mwELJ7qf8AI9V3kmh9t9jO
28XbNE4gN4uAcPj5jiBxAgzv+kKpm4yGWClhpo8iPHysFZN/RUULZ2Rz3KD7dFGl+MtsKzZcS4pL
E85IXZgMXXDlRGGUu6Y3EPkh0I0tYNkOdWWVRSdV9N4mVRiQnbFmh2pgYLgwyCRrgHfiUmJtKYCR
r/THez2IXehIsZI3tH4gr7Ioy3IwOBN4fB+9cU1v9PsgxLEQ3dqOhYcKFxPIhY2N1Bpo9E3ptzxM
v38kN/EyrmpM8wsfV5hYbqNmg4FGB2KgtNrefA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
La1WLyFCHNKQHG3EAv8x/eQkNBbV3ipPhRdkKTUSOpDrvSsCquHG2sPbJvCGlCIkbaGiq8J4XrIV
itmjheu7fV3fvD+WE2rbjFtgZKLv0HqhUX5Ld65luZ3UuEOea4Wldfmf1tI1b0gBG+i1cmwQ1i1J
uDJafcRKQfCc6flYUnqEeDghcox2jW1opJr4z+Dz1yNLIiEPmXy1nFGZalVkV3uK39Z857nVjMYB
KuBnlrTK22FZGO/gaJdgrIcJ6wTgL/F2Ybn/JOkzdR45Lq+VKAiShjmFm90EJAo6kue6NDuuYGqH
InmBqtD8I1hZAcsqWAEwmeMoG0E02Gk++/g90A==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 17152)
`pragma protect data_block
7Vz/O1m/46oNPXk7y40sQwiLgadc0L4MIO4kAO34em6586DFe3l9A0qvCzyiSfbVXCLHUt9QDR9P
aMpuVmGrwf7RMovogSZOyCAGt+cB6ByXh4YCIdOUFsslZC4EUOlFtRY5ZsWX2A8vBnzDAANwLbC2
u6WnTxJUP21tP4Ym8QuDbvMRR4IDxLyyUhMsNoyTafArSE9x2sjUveb47CdLop3VcD3cbk/FhUlw
Kz5HsEX0gVjt2xpJbNO7o1/ROoMhbolUqy6m1QWOeQwL+U6vyrOHU29n1l9jOfEbjVD8/PA+3T6K
UVQPK58UcYuQ4Toi/0oEfEFP/Grqnii9oPXx7APEf6A9EfL5QMIO2AtCDZbuOdFiNs+CbVvPHoGt
sWl8uLymkdSxlTyCrg51fDBUBgdZnmPXnL2dMrLZsMp828xutgn/GzN1oP6WuqtchjSy6jn3vQBO
9CibJbxXjaqJ5eDOMx/FeJtjQ3z2oS+KqtRomMN0emDhKFwqN5UtAzuhk/5gWAZuu3KOhDR9lpQH
BGuHb0tPiARiZCm8S6Knr8ucv41tHj0t8K22yeNHW0/AmzLieGIIolDq8JzWUtkyfyAb8TRj7tEc
z7apclvh8feCMbU1RTE036PJ4gqB3d4bxkTbL94f09d3MpSYbdpQuW0UoVnHKZHh0vzw/e/GwLnu
5mJzgAeYzOFEjl6rztGdg+EOalYaaS018yGcSuf4MF1360OTXODaOMGspO1Go31mWfK3fJ8O4ft/
i9qOQ9yaH3F5xMdY75U3eyqLq+NB9oL2IY6YStswvMV1ANQ9EwON2CQsVnkW9fZ5Pr4mWDb3K7kO
fOD9naCk5udSJuokdGGEd9ewb7qZ4KowyPzibC/+wM0nGVA+fgiXOm4fp6Oz8AvX6yJ3E7QwW01p
MP06/eMOg94mkjvTxKTWKtEN9m1ixlT2IvCNbX37fCcZFxJ2ZEhmeAekYym21eEWYsSk0xwFYR4J
+l2Q1hqlW5MhRLB7Rs4qeyRCZ41ZijkqckEIOgl5zKqDGRi8PPLRs089Qhufo1norzxmnThNdTdd
d8ckBkUC6CyXAuMBvSZ+rsboanZPciBeoWJj0wYEvxOmTyT0tFoNRIDAdVVn/dmQqKBpC2w/Bha1
4ZwFGQJ7EnafLzxhpSBThw5ydgct300FLNN2RoVps7HkfvEA3PSpJux1exTijWAcY8nozu0r1CRr
tZ6BUYkbcbENXwiisjvgOa6w903z7rmqvSBSm0epdReRsM8xp3g8NRlLk3Z8GTAHq70psMtZ/pJi
jlbEV0a9mLEipbuSrGbJ1JwNfXD5yMiwJok51nr6jFlZvDmKCXI7P0gNW0nfQaGjb7AtQSqzyz+I
XZfsRcCGsBhZEfRBMedPgZaIHqrMHs58htzhfsBWZy47wolGW3HRjQ7SsqdoVacPtMyLjACEYjoK
o04Q3jAgSeguf72WD9GSnnVqjc7pR5/d86QGY8mkt+cbLln4LvldlWqPhlPbKp7n0vKkfdovZ3o/
C6bE0MiJlL0Mw0lkmtEje24gVx6GSGFc/mMnAc3VziYB96RyNL6M6blRxVEwYGB388RAXcEd5ppS
MnUk62xqviXNXP+KduG1y+LfXugKkr5W3gfSaFfPFqQPmXpasE9IxwiN1xZF5XxCcXDo7qzLvZHx
zgugzqhk51k/qWc2sExmviinhX0EW0bxLVLMjGRm7oYkD3SFb0ze43Xbzdbk6v3lNE/elzmIwjSP
nXLkmysTQmqI1+Zr09wQwOadiaoGCFaqWBoOtGD9j9D0uI1b2y7ZQkot7+1N8XOKj7M7q2t6sCNw
pD8wbZPsodWjYXpDnk3cgS0Zx3o/Qml1jehI/Tbar17O0wSsOvlaRZeBHcktT5vkvDw6VpIeiuGn
aiXOG7At84Uebo1EiCFBNGMocLq3/9smM7L8IDD2U9oa5Ohu+mz15+t65IuFrU5RoYN2tNBUqb5p
hXztsfKWcSa3SGzJ5LFxt/+LaCnSdCEMNWmPOPFCQRczYvT2wlbv8WdfBdguRHD/LeC0eVoVQS0o
eDjE36tsykekqcUVfQo2/HKbTJtKFhLunZYkzuMLDp95ekt22144w+I84wR8277QSRE+KRP2Hm+A
d2C+1hf/SLu6/U7PO3R1bYBA4weDVe1aTMnr6DJmy6D37WNRMNqVM9RRehYBN64ezewFt0UtCJWN
UmLO23ui+Q6hcEXsrsT9weYqZ0gyuklYrP/omvKn2JIABx7ithgP2+Lj+wmdB/ZE2zBduECzrOPt
xoowhJorQn64JxKbzbb/z8SHM2DKQmEx1NbxGnVqhU3MDGinRIYJIgLGu37wm1+B5Ihs1yvRM6Vl
1aUYXqWfc3Q+yMM5zGmLV+hmnSRZBwQQIPKByDN8xA3H0Smrd9IagI8QrF4FcnSTWEclBh4DgGds
Bs3vxScUCnDAzQpovY6vck+pNRvARQ6iVAqGnMpiz+JrIvqi5mtI1kZ4d56jSzRpt8yrc8bO/Pdo
/UiK9BVASl1386iPNpQfBwzD8ztJIm8HZzQpnVGRTaBq+aWwATNcUM/YeDPdJm0qUdA1VQRSY9Sm
Msi/fusyKgXRRVwUH3nWzoWhmeM+9CAr4TL1SIAZ4eJLBzJeMWJ6N4aojdCB6mOFRal1U+A5eDgP
UiCq8/sOCn9CzYyIlJLGYovhiISyxRL/CrTY+THn2Fh3u5/1j/1r2WnC0UZWDGGdODJa6x//ZSPf
PCxaLyCxHq3jop87zKebpZumNcNx+X2Zk+5fxZxSdKcRAFEjuITMNB2bT4ZOPHMt3ApJQN3sQlyM
555Wssj5cUAphpBr+lITWwMlJaI74AiFHvzKzS7ENSt7qj7m2fzNay7DaCSljjANV943SZIPmPYV
vCpAIVP8jqqiQHKPa0XRdPmTqbesmAitY9ka1YUnwK/7osAShHBNiIWNX9wmvwZicaxADJ9+tMPL
rVknwESHmBUU4cvYSk2o5aUYRUFWubpcRuTA5VtwTeGEstU2ROs6sFBwmzeUvtMOf7hoDzhaWS8D
ojZ2J9fl116xDOOvpHIdLC39M8sLQ6G7yKfb4QP1Ffytk7R/PHLyiNjOoaP1Mv2U3ksJcPC5kS6s
O4rDG7lsFzn7fjz6m0iozPw7NPsZyx0mPyIe/+lKyFJnoEr9V0MVmibe794uEhuCllo5mNQ7+ea5
IMMlx7hVi61gs9R4JP4kXVixVrbd3kfz+YzwDak8shV/ijmHRA29GKMOEt/o2PrUxI33SyAuqhYp
nsIzEr8DwzSVeiNi+T6nEgSl0E8asxls0msGJC6i/tvvVjCFOA2qKEYKaSauiUWhEuV2e0pKA4g/
DtuPAaDDS9Q2uRY4HqzOM6x7UzpO1CwS9rjtpDKs1oLMPP5FaPG79PxsJMQ/9pOc5QYcrm1YLu2D
6ldzd9i/oXMUq5EIuvDe6v41Zfigs9cm9dOjbzLylzarqq4wK2PFwXqUNE/YXIbDP3A0pH/zdK0s
I7xMkPCj3T3oN7jNe1dLILhWJ0l6e1EDIMrHlz8Vv1krQNo8iQBXagvwCOoquEvqK6z00dw4WNql
IEBuOgN//kpltEE1zM43JhGTHqhdo2aZQbBVDC1misy/cacCxA2a6yi2qYK/KqVaak6MHn8kUV1k
1YuoIfsUkEVBbgsIVH+ZEZkGeIapA75pT5MaA0JCK/rjb3+RfZHAgiq0e0LTxpb+Ts+926ZgQu+a
SEHeEdKrTU80ILlRM2PyTicFRjF1uWFU+1ZlAdQxNAwBNpsGyJ5AoI+8KCz9SXSKxhHaaEdyWnXe
UeYlLcxs9esVeVv4jhaIyKwcAFAEgdTwE247GKxWjt/UkICmHcN3JRIGLh+EjeZgZ3XWkO65vMzj
eTrRIj3RNBsoeMVIO5q93IgI5kfY1gSSQVgzs8tRhqTMrwQsKqXas/vBQGPYqNuGre4VgDl79gLm
5Z3nzUAYs+/qw8dAdNRNRanCsMPlKq2DIkUryRxIG2VEXqBK9D9nfvqcgFU3CHUVcqvH27FuWCTB
A8I/rF2JIBjkvc0S1P1Z5rSiSNWoQs9WheS27RLwRLjXt7wrE2pR843xbQ45QNbUDDnyt3LY8FXP
BQAE4ya7wDOyhMfmKfJza6u0rGbTNPbERhSKA7xJD1y9DRlSwXYLRUwtugdbsCJlkwY/Fd2vn6mJ
s3dBKbUWMNpo+9Sj8d5xylNpA98KciLtaIORhvVz0xqjF++eXFVVMp8i+ApaGjpJgw5e+k+khaRE
hKPWeBaCckLyAxLoNZeIKsnNAuGvT2+fmZELLBr6tqIdSurxZTKR6o6vTW7M3nxzUwOOqIItFlJ6
G278W1TmZ3FEzPC/amwoqk3Mg5WbC2325Elg5y+2O20J+lGj9IWRcMoJvdYXi9Fe6I6iDw3TmZdH
jQ2Fmrzb2X1zPisLa0UVp3Pr8j85Ryw0UhZEMPvuClz0wxtBVbbYqVKeVo3al2ai5OwZrXPhCClD
A/0HtsK3h84a3vP+KDzk3kF1gRs/zXsRAFpIvVQB92AZ2lj+4sH4Omb/rM9qt3lieOZMLdsvPnhs
4BQdeGdGo5IDu9K7I72j4CtLLu274VGNyxlSasOuw+84kI87Awukn3sH8XFUGYZtfk7bXh4NULFO
R9s9sjpLa3U/m70nLH+oleriSKKM6SqlEFM6UaDL7ZwD0jxbidAea5A7arbcDoFTKv0+fg32yQB9
ZtyndGVI/nVJeskOlGLNV8jfaVCjO/czlnFgd6CPkhku53xFr8d1RNngU8Z5xD7lrSBYxUlNrSNT
H5mcaZtNVbDvrNZAthjEtCJdzUnGJijZXDO+SjtE5Ig9njoyPPBtU4zdaazIVFj7WCGrM9e+GeOU
FWNiBACsNFxz2Qo1Zqgfb1iQedF8/aaFEE/NFEcpvWZNbap5qO5wxSNwFzTQuwoMCKaALjsJO9J3
pe1qljyXM9aWs9Rg4jAoc4NbDrxrL5I9CmmM3vYxyFTXNCUC3qnbP+sAyjn3kOW87JPsbZCUI4HR
48GiCR0zENziTC/cB41RaoCfk+7U18Psv1qp93lkUwHhVeKJZ3QeGKuaBO9JIGtFKHsYQBuFOP9d
7tPulC5321NRqk8nM/16G8inezKf1Zhz/kYMaTcP6XUXzxS9/K5zU27aQ9xJm4WyETybGDXbBNEn
3F+CCCrqoI0izJqNHUzD/hEsVjnXPtbaqPa7uRmlm2mrscUHd1GSmJ89vEu3isMNZ1sXwcc2MS2c
3jimwAC4xt70b3LeAhewPfEBqh8C3Tbh+nvCJgLlhbdyxatcVg1nFpi71FJXMrqgGEo/DBCahXDq
TQLSasMdvO0zMm+UGBX6cBVqhJ4+lvd/nmszYrQUqa3DcS9cqOnuosGt9rfSc54cQ4UsbFcP4ZCt
6P715VoD9JVA1nJKO5ZaR5ca3tdmbf8nCa0Lpefy+1NET9OsRqlgBYMAFX6spZDfQgxpDxXio7wx
wNCnwMTTj5FxtJGYaCWxBzSX0fmLB/mfURWkewcakSPrTwX+DjOpYAi5Zccpm3n19fD3MaQwPWJl
LbFEoMPfzwyLZHYqlQaIcBU8pZfnlGRVC7neMyQMn6FO47QqKrDM+cjhjIzeMrNllXBp8bICU3Wj
GFAatV90O8yZ0uI2I31t3LfMbxECYBvLvZVPAXXYmIwDVgOF57vrOehTa/o5YNwv0O5JvtU+F7l4
V2eW2TtBF6THsiqDBDLLDbkk1aQhfJTC5YA5h+6o4k6UMQCuLZHFN4sZJ58liga0i49PY9104Rax
oqQbCAdiRYOWusDV0+HwzBogrw3crk13GYWWH9PCXlwP8KNBESjrlVyHGO5s/r/OK3FT1qK1y6sa
YFy6XEDLXf25v2DhxxcTyEV7hsaovs/M12+6DKHWy9a5vzmZPL5ONORn1m7fjxdLX6C5YygaiyF0
P4y4Zxxlnszg+XNtCJkYPh040xlG5Y0rgv2Qxz7SHIkK60Y2oFtp1pgsO4cfEcxJxlnHu+mKGNaM
nm7dFeHQ4w95f3SOTZPvcLbpANCQwEuLy9JBYFrAqe3qx2tY0htuvs3Ms2bK6OK6yQihfkCrYyKz
A10V/NM7aGa8JmraokaeOkDFDYeIBE4sriGsTO6pbe9L61emgPeCAw0qH3kZtN3RNoGVsgoAi4a1
oVOjPHKgADnECNVOjQA/2t7xHkwwOmtA/hr0eDT9IkcIMhqGZ7JgtQhkZvsQ4ZdG3K7r8lzG0wJa
PEVW8yOzwYnz9D2+BigBceE2Nc+4Gpo0issIkZ0xTJ3qDquCqGCFFO2rNJg1zkM7wemXMpVTUEPp
jQD3T7p7BTz0qaxQyodbURFJ5pIs2J/Hpatior1HGDe5OSidLLzMzBFQurTuAzWcO/0MwsbXIFHv
MkrBcQ7SIk7FZd9CE4Cg0Agfqoxez4jtT+rvwsRJZgnUFwdy7WxYKmketKxdqIn6neQNAlVXXj8m
s05nHOoe5q8/ixop61/p5uk0rm8lcDvlhwmmcvaGsvXr0nwjuAfVFEbvAWv3kcmiKYWwyxay7+Au
OYIGB5S5SC9GdEna+w1gTpIXcdqS7I0l6EZHZBjk0dE5EvYUewVRFDt07qIHqdZjL5p/3osocQxH
Azd6eIHPJ1d3z6PDaM7+VMsARQstxOMa5GvHQPjmD8aDewT3ekDlQVCfXQPThYYtck+miHfzFKrw
DdrV0MVYoidQSN+8lyw2xjYtIVY7wqbO0bpfTaAI7BurxQYnY0Kakadu1yyrwjJFw7bC65+EQkMF
PZLUG9oLBv8pQH4Icr4ZHOBwfJ9wEnlMVA0OM+CM7Y28gnnSNn179Yjde1RCShpVgmgXnSumuDtk
ckBqUzlBl3W+f9Yb+ecNvlgcRCLleESepFT7QJUWSA0uRhS0UgLlq6F9uzmbGxTC/TBTHECN0o3r
pcyS+ccR95FpdyHLFnJSB4pFa1CuqJ+jiiaEjMGUhht/lXIOA46yqbBpyhqpZeiea3hiFEdwTc0Z
H7B+uDY1ktzUj2rNM0zp+ejCEaJIGHQABkOq3xKc5l9UXtEzawI63Fc2Hu3CTwxqTCSyckud5zSE
o2T3kjN03ta0nYwfLMX7y93y3URcShtgEEASFnRXMMttC28PBFh0b7x3C5gXp9o4bZfTOVg7jsXb
cG3vYpSKAGhRyrC2pKw+a/Z3bxLrnzDAYs4lXJme4/OsPCbaWbo64SxieWCTumPGyOLcQGIMWV97
qlKIsaAuM+gedbiBY6D2R2kSp8sB6FdcV+SQZuvLPx7vblnxWZZgwH3vVrcqnMgr+qUs2idBEeD0
rqFGKUivE4RE9y/AGMkFdhFYAA84nZVBlgQEAAqKuU8Jb9fPnv/j7BptT9r9EkBUfacImV+zoGzm
t3XEsQlQ7fe/qajWhRsCFjWJebImXbJPByXdyawS/iW6KPPg4D36xgJWyfEH/Ua3NIU9QnerOupN
VWHV7oRAYJe6D4I4bZn7FV0HeDYVBpcq5aJKfFGp8U52W2KjELMsn4obEWAi+xusxE7GKOlneYUb
0ScIMcdwE/3ldWfMzTbSnfDmS9nuKsCyIQX0ooP2Bs/SZGSIPme6lEkEvOcFyHK2SFam1W3BViVU
tts05ybNY/dWsr9kyhYjGm6+cP3Yj54p4OWAcTaIjlsTv300te1vRs9nXzt91HtFYlygasC7GyyZ
4V33pSM6qZWYXKjxKEAIQDE27nx2V/eTKBgCw6t6xxbh+4LF1e7Sy78o7IKPjwPcogTP2XQEKssD
fGzs1d169t4BDhCBwCO/cr0clhR0wX2AWVd4/nHfFboSaYdgOYH0m/Rzn6X33QivjrAkHxoWX6UH
YeC3MQI75XIavK2SyNw4rKStcEdp30c/eyOr//9k1r+HTatWwveavXYATIVCiRBpUk7fVulqOj/1
v8m9WZIPzMp0gHPmvo1MlkGNfR1ONwO0gcZGS145tFvmXJJVcvtoxHzGe8aAWW9NlilvoP/Gh3Yp
gx8+IHb4UN7GaJLIRs4JUYItJjpoyy94Qdrumw579+2nSbfge9mTjQFc4o7Xc7FhU7jVLnq284r8
7C1oAKwn2rywe8jVxiqgMYdjnLs1K2XYoFtVKqsh77UnOPOZ3CBQInZ1dzTQlTEBkxafQege10Zy
fwvbbH0ZT7uO6E+jJchtbqcr7Zuq6TPnckR2vezNXOBmBR8UhUTFiGzANsQFl63aUK0AuVrO/5FR
Q9TgKShSEkFMm5UsWHxZRNLBEVyPgchXQKBU0AfQQA8ZiVuxXjxa13dbB+iJdLQTflXaZOZEanYA
5vaAVrpjwdGNPbQiPU3g52SUlFIpBM1ce+QDRGSxU7RK31rjS5cR7SDncJhzF79aLILbTad5+7W6
5T4Uww0kxcPgBwBfiYD4zOtJKruj9usQAKnaQXZSzVf1sqwUCohGsUyponH5DXjZ2cXjmL9mB4Hl
At7YenTBBvna0U/hkwrcNh2w29QY5HFmJKoUvtj5TAE0ONu8tRhckox22wdSHss/H2s+73ZWQTbh
5sDyajXwZx3KPv+wkd9TyNvgWNhgfXbqO2bbQK3WAtGKCnjTmPf3fOJwr53AWqAwMClW7NX4lF0h
oXjC2o+TggLzg9c725Hr5FWuJy1cn9tp+o9kchW3eWAsdRnFpIC7erllD6HQRIc8O7Zg8bcRWCU/
5oUBtxh6mKRmB5FpJztkJuBUb1Wo3TScNH3ERzBRGh+yvopZmEcfyEIgfBiVn7gYJIK77jcP2/8c
1QfgL7updGpejiFNtSh1dIYYp2NWZZndDAjECdBBaff/dXHP8mmolOTvgM3gO5tJeyw6v9wePC2I
zlO7tsnWQHjAjemoUqknzrpMWhkgoqaYIIG8fFA9If771uQaVSzUyf8jQTEkuvud4rohZQuSHCFq
GHEDsDlKKrIzjYffLsDkGL5fTVVyt0qNhhheZ/CSzPgjowKgPlWkdohSQxVXRJ2LLuw5c/o7npPv
3shbKXJa8V6hdIQrund3c0VbepkXZwfdxG6I8W896DcLHrZPjQ1Hj0oYxkVxtKPzbfKhYhZUrXhD
ZjejbR4pFtyNJAs4Kx4Uvok4c3AjljEijJmfWqzbYNIMHhDeuDYE0PsbP0T4vNkdwlUsYm7M0b1Z
U9i+JO7LOW5oSmI6tWUKcj3tXxKtxWO6w4f0U/cdZoRIyUSjbBmTS+2e6VJ2BoP23LfFMk5YQAp6
i1pU2+GtrNUx8GGLq9sFPR2nO2UTx+pfNOlsn0xd6Yr1KdkCGGm3wbdQaA2WtHBGRxnGL82EhT0O
G1JgL4A/RJ9Cvwu69JoOKCs6okpfK8thjMtRaD0nrVUZjAgL8rIwyNN9uF141oztvvQcVScMmhKi
oMjzagMPYv2+7MhMyniD0LR5vg0GKBUGtl0jA6kCuJFDcfYnH5MwjZ6K4A8HemqD7uar5MMMfASq
amqbwo+cIcyY00prhOz3ZXKm3qJyM0O3HC4uXLdzOqRQkuJhiXSATNJo63BmJLletS7zKHZSLp2u
O1N6R8LvRUpRdShZIbCSdYXpHw7q63xD21fq2p4lMH+8IQj3ok7wVlRuaXc6VzApJ4hfGuDelq2p
awAMjIZnzwmGJrxFlcmLOBElqMAzwRzGq7m4QEtCc1piEb/V4ALZWMh53AS2kpzTOnGktwDRs7rN
4EIH93k+iLGJONQt+uFLIFsyW/vbZLVLh3TbOD8zOLfnrv2DSDP9eMZx6jJzukg7d3gAWtWnTRgd
5TFM31Zw9tHXtZHPe/29PQnVyMkSiMNjpH98Z5j2lkoecRtx2783T/JXWIH0XGyVzJSaA2W9wXCt
EL2P39CALTl036ytIgdslT2PkrxvDsK/+TNm+TJw9pK3oIfpsFqHFY6IB1VlvTlnJ80MEGoQ8PzN
CPDUNMvDSyq7Nw7MmHZBIRlDejF5hO1I0S8ssuNJxNrkm/ImkJ45+BhBLg8xpSmapkVXFSQ8RV+7
LalWarEhEcfOvyjOm2/auvxb0kg892HgeqlMgq2FUUxeVMFzTetG1aiYVjE7Aic3c5AV682w9QHC
i0CU1hAd2fLqOU4qTLfiLb/qvAEIAlUuCpRxjOplvLD/wjEhN7x6VAP7Y1lme9LqEw2RcG9/bdDa
ZhdzUxtVrociV7Amle9429569i/z2HK9WUseRIGFqSzmypmdRmXH5ioICneXVtOrSC4LOicUKelM
pRa1T+yGPWXUHPt9d/Fq+xhfwi0GygMZJ9MtPBOsWoHiLABQG4BVtHshPr806tx5Cxqq29d8N60I
EJ31Ey6X7mUot0jikOiAVx9KgGJ3yic5unA7t26AdEWrJwbU9Qi0S/K7F4/tDg502AdPxiGvB7yc
0r9mZmZ3CojvkC0Iz8xQ8NzukWRgAyi88iYSjI1/0iI/y3ysxHjwNnDOQu6MKu2n9vY2qYmoUH6p
47/Q21vKOH1RSLHZaj4AyanJqHu45dNXzWtWBjl6pt8GH9yRL7jXPvY+MIcVP62DrzztvYIcil6J
0cNLEozgnS+SlJEVeNzo46btgdbyanxwK+J/1DdFqr0r5kg6ZSqUzIa3gxuJoFGTVBi+5mtjao06
z34DMt69qF9fUY60dn52hcDguP+MVOOSPPu6nNZTtijgM3pdIUVIzIB4WzTiE7u2BFTUGAB2GsSy
rJcfwTqLcETvtzGk1fD5qhEZNBvgbAzLmXCpri+7v4MwmMDQny/ic8wxJgHGI/cR/h7QrKaJaSoI
Grkqpj15YFF5s0KQncFZY2Ig16VBmD6hCB3959F0EN0Md/L8GTl+RLuxx/x2mw3IxoVD65kPzLAu
SeMVWqPh5kIIyB2OvUxsiARXAG7Ep8u+U9MgULOIDVxMbbUXe/dk+zZz8CK40GCUsraWpO0SRVZd
lhhg1Z8vFE5+8rLMDy9lybo595YP7/q6min2JItBc8BPgIXXpKVBbod/gFON0aWAEdESM6UIxY2U
hQ68d72ZLLziLwHEL339gBxabJAYepjYfifZ6JdCOGnZadY3Q0+LN5bD9f9v0ZB/VKbzeDn8hlkC
YvkHz02O8qR90q2ABrY8xlUJ+JMIALeeUZW1Z66NstrAqG6PZc3PBgPLR3wHTThKGpx8sSOLYv3F
zaCL6eaFuHkFdt+mCIgJnZZW92jdIY1J6d3FkydN9D4eprWBCryNvUbVUeWK9NBZlSphBE+O8DgQ
9XItVmof7LvzeL2/Dm+jJ0qWjQDpO8ClM45MKYw75DXpyxlDIh2qcf4W5HO1DXtprEcC3KfwQFOt
673yOdvXdcz+bs94uQFAQHy8+XcEF+GeInOpTWG+q/mWMy2ibGa18U1OLgon1kDwr/qufsqJD3xV
WWXmweKEO+sXFE3sU0ceQ7LSDi9C7jsNz6xoF8BLCTeavIx/M9kp6Fr7K2TfZFknYNbkzVj5Furw
ykNRzStzKpF6yQwYUdTGW9XJroZUQ3MLdTrbDq9jKLEPCsE9xcRdy02cxEfxxxRNexfc2EwhtApi
KVjvMtt2VE92+XcMmL6XGqW04LGKvCOAwQVO7cuGm77qBvHMy+u1nZgRN8nCBJHS63c17sRFdGDV
IOeqqGObdV8BKO690oWeohjyoj5KaJtJ71wYP30mO0BIfnce9ukW9kUabk+bUYkmJ8y3K9UfTmBK
2uDGdjA/PVSQCasHxpqFVUDjtjkPfS+1861SZU3LN4lwOmJxN/zfNVoFFCsVw7YiYl0MNRo3hWbJ
6Y8WmAJagBQGlKn9o6+ztlVJu3vHTRjOjZNkcFxRbU/RZwMxMo++Y+r7Oc7iYs51pC23OVT73Ie2
EFErw2UfSwrXZTFc6PAYDGTINeDaDhjNZWaIF9/reYol+E6hJ0L/G0lX3AKacF3YE/Ox52cBpNpw
mNRopRZOiT01R3FR4ForCtisAOSocqntXIIn8IiqqN8y33/8/5gNrXlr1wJKrHwrIZR2SUSwm+ZL
WYcqR9kLDJvuzK+X5u0N20Np45fg54/xJ/906lBa3fUV5+iyiGUykTYAMizHXdKTPWzk/JOPY5qV
R5RsbwHM6fvewMmsfi58jti5GytjYd9HreKLJIjJyhGUQLrin8rfr95CcbbtvyEsd4SSqbtf5ipD
EtotMS8t8ipfjchlIYhNVT5ZVLunEhCQLPmWCAww8hak4S0zbsG8wz6l2E0SIhOLix0oH2UsEKxl
VylaKpcMRwGo6LWHKprLWjzvfjJMfVl1gjxgaUTXbUzGQOd3pfyxiumPDRUp/j2ZLxFRCtUw9CcX
NIpiVFaDJ62su8tmIavmeOo5qCcCqR54yxvgXiFHd4yr3B8F6uwuJUwZ9hb15lXVwjMr3jdSofUX
j580NLipZBFNkm3eOG2j02Q0Ohlj6UJWRmJKtwI+zX+MgoJ+ytXUYsNgDZ3h/wzyDkeUDe+o1ZM6
8fge61nRnf8nWVfETrC+XNvabZ9W+94K/kfKRmjqD8a0jBOz8FQm1JE1taUXKTlATnVGFivxHejd
uhSvdIvcRR0ykeki8qncyCsrBLpDQoMqh66j8htB5U2xScE3NDU5P0xVZX7ZlEhZ3uqF5i45sEPj
NzUvyRr67OehO/UlVfk5Fbg5a+G9+Z7CnIQJlxE4Aml4Y5iZHwwwU6Rz5DjiT8VlCIF4twB5iGUJ
P7PDFGyYtFBjUGvBRgIBDCdgWfRRZ/e5PiVA6HWy+SieGoq5nFqczeI9zJNvYna7ljJz/5vL6xwM
Oh/qBma8gzZSWSRHgRTtiu+K3qhXvoQqD4I0ONrnWT+5yZ7gYQ1ty7wOuv+jQJpBlM0X12gl9jxe
tcPjmEl/F03NbLsfJOr9CZk32iaq01UT4ymd3clLv717B3EiUb1hzNTziTuuTdbXtmP2fyMt3VDe
yvVqtb9R25rfV0ivZKusa4gBBkfJm1sZBAulbApIqgWSBBFP7BCy4y2o8hMz8RZhJhJcrxktFSb7
hNXsEnn+O2yyYZpHZPZ3/tGGOuRd67ano+tPnsOJju6yGuQtw+m/Va31JlgqLRZpm/Z0SsZ9ETSa
F1J7URZUrRam7RhqZVEHhPsBll3vbAXoc6R08edLVPmNn3GYVCax6btYQqkZD4NNzzADK1fTCGNJ
D6ETaDhImmDbFhY2gpDZi9EsqKkazwClMmrPzALxUthQOhW2+/RoI5inxeWKbPEarX6/rSq/uIPn
1RQVtHo7UfeDaULp6cbCdFDtFUpfIrRxgdGf8OPb+1rEKq1GbV9S+3zoSso75Np2xOQrSAaNl6xa
v4DaN8y9pTj25+5WWgK/LebZHbTyAfS88bqBzxfYTIYzpZdcCFnIroRbwJe/a3rMRIpG74PzG+Q8
cLA8gx1oy0Ty/Qbqss7qfRNPKGieKSliYAh0lEYypvg0ECWdViGKboU6BYxe9wr2VPyoZep3RSpH
mpLfl8Q3HiIeq3psFyx3/ot8Qj6LrBDw6f3LjqOpcB5SP5QyRnzGuJE/a9Rbi+VRl+XD+shaMy1g
fBebsHfHd0nEhFC34g+UQVPYyYdiiYFtn4OYTgNIQ/1sK5utKMubpseHR/XfNtJeu1jbijHlK5Oa
Pn2KrPM4d4nYEM5ltJUN9fhjVJx6R+IDNzYknFWDnAiiWovdtU2SQQKdkbvm8MRLS7GHaNbfeKN8
4xveOWsGIPD6ttsKS96oNFW5cDjrCdB6ah8+WWYaayPgcQ28rqKqtOJXWk+AyUbStLYWy90suKCL
5S+yqWDD+rnex/C8m/hxVJY4EFzBs55ki0hqCXJEMknw2nNZ/P9qOZU/7w/PAov3XUzblSl+MuoW
H624mzIe/PjXe4fJHtFAt1bgiqNt57Jtivqu5HxDbLZtoTqnB7zK3+Lim0U8eZzVk7MfMBnRtpfF
eBvBEo6YerLp4V4vn04P7AkavW4DMQPAUQ0eTBTfAWiDNmXK1/166y34Q/b55Qp39kOQtO11ZV6q
k/GdcNWm0HMb38spX6abFXMWb+0ymWgWhZaJQqzY5FP35Jg3VUMulb15GTlqssQRYAOXb/Yq5Anc
XagiPFzWM40S7hRXoOR7VutIPmpB5wrXrVtxkxpb/CV3FsqzklUoy7Gr2inwF5jVdNHtc1vE0MXp
m0GNo5Fm1kZskC9zGxnJyNTWsYl7/4S/4xisSreflhe0pX7tS/15WkU2ILqxj24kT856yk3u3gvv
pxCM6bG//jTZlrYS7mtoQTTI1kFxWdidYXl1trESb1T1bXZZ6lgH1OwyA37t9fxLI/Mp3B3NY4OL
+W+D/URdxIQ/SxZBOWL2CyCYkOhmWwHo5Y3uZ6sG+oNtjkAVJpx9Sp71QPY2y32BAFla1LdgnZZ7
7+dP5o4exIhfaUK/5neAs34hut4tGGQ6EHRvPJ/dBJyHrgoueevC9i+4QyX9b6kEImQiLTBq7haN
7QNlEvpUZh6Jhvl+069h6mVc0aU+CAvTz7ck56VNfZOb6Ce5gwgDO2uuWJRx7nAE3y9uHGJjqNbD
xDlTrcgqUPbd1RmscMxnUwUHpE8op805pY1q0OD4NcjFiFScgVeOc+GFkiymxbPghf6ol6QzEc5u
GgNv10hOWVfudO/KPXRzsbwMZloXQCduWyuRlhFgWxuoZc3CaVt9qWFZFmZzlp6gnM0MMFmK6J0U
7q8Y7CuopQWEV5SP6AsOw+kTNYiNuHapk+1E7k6XBB21AFyWk/KzZUWXZxvJFeeH3NLibIIH7Rg4
ppdIX7EMN94rjwGAQ9WNFxMNtHEssR+b3nhCaS5vuAh3r1k/EghawLJUNRGrbWCnEWqcPG9h7Dau
kmMa416dKjz2OJ3rUoSiOSWSp87fFr4hVhJs2H5bXZJZcRLxdn1RowgJkMwFGVjD05RjLMkC8klP
RTD0xXr1DGlFkiOcl+EIGH+rewDkwdmP+Ef8Wb16VCw/8uXhkoLlsNk3P4WO1G86dpqGssqzVDhQ
MnBUM32A82iPhvIPKdnuIl9snIbWuDrBBDxLcAlcndX1J3HMHDW7wdneZMCBwa7V9zEHhevLMvJ1
Yzu5ODU51HiCN9YqKaLUdnX7wzRJregkvlXMZX7XQ2IDq1DT5vCiBHtATtzZJBEb1+R6l8ovWrLQ
X8B4bpXBJfIKVPqgqsjgWJ2v57Z9jj69ERHqwuZVtO7/zbYJDcv0PoosDc9p9F90EZD1uKpeLH4S
KS6n2D5TK4MxJZfc9AYfZM4nsarPjkthXlD7N8cPixBv+XhtZMj7v+D/lfl9qV6Y+xE/6r0a/C9P
Xl3e9OdnDP1R1Cdm1c9+Hrn1uk27NMgwIF052kFTmoNN+7TxcHwHxVJxYWN2ZrrMbND9abm6eD/g
QQg6Leju6wE8geojOn7vAAPpFQR2zcrtKkMdH50YKnclJNTgYPZMlnlkWUyiknPKjCVRBJrhwdpI
pMbTcfnwO3C1Q1Gwd5v0kFlBzEuu4xDxov3VrXSTHrqD1G2FPmz5szhuULBZFGkduuCKbyeySQF+
ynPxZK7nFGw7ox0ZXTUcvfOXUN2Xx3p8JL5adrCgFe54E2YDLaqbNBm3gmUQ/u2GjXdXLxYEHqE4
VsFKqWIzvoOCAoFeA4BhqgYtExhxrNEqFEWxZRPuji6otNZ7XmbXRmbXr11PGlJ5MX/tJuLJnAjZ
AT7k/LUIOBAtENriM6SLnDQGYIAgr5Kelnr1FEF4UgmKPM+iJ4Kt3oD8sVBjsXr2zh5roU+uNq5c
QNtDqCjcHlBuR+3NhQWGiafXX05GSdSvtQ7a8pPV8cAtfPps/D9rUrKwgdzSp2tqc3xGdqotYjod
wETifEdXDFhSs+tNx7cqtOpuiVgwSs0KFVzD/+hFzoMX6x6BPbA3vjrwhYoL2JCrOSNlIzHymMWG
6LsE1hZeUiFxfDmERzE0s2SWGboNP3AkBF1LPt7KXDlUvHJtcO0y+WgV64JDsTFSVTOu/iw1d4Yi
5iyOrX13rrlMyj5bto3WyayY+w1vY2phjVibHvr+HvWrG+FmqXifu4GF5Tp2/PFYas1/6ozx5kkt
iRAEcF3RDImXqeSOSjff1rvajSO0ltn9jVi3TnD1j01r0kx4+l1hatmQMyhISXSahYXNlwVdRJrV
LkG/8IhFeM0pUXnjOLB6QpKxV1wSJCYDbiw06tppNP610YGs9uW73EDMn/5kk9hmevOKzkJK1d4F
zUbNWGZ7dlQ2lpSqOdfedSifrVhsHn6PoDyI/QOqUK1HDiqrmIULWCdb/oT9plBGBU728NwtJgch
7vRyabKCdGyOJVVxCTh9XUnqiZVXZEVDqaRQBbbSctnSeGN63P/sduMDAVGAI82LFSkTJ5GwxBlU
Qo0OwRVkqaiGNHZwMQqX8SN92DHI0Iy86oo2vIZQx9a4+YA8ItVWu7WLBfqfNmU9QpmhfU5DQrSF
s5cK8heY1nQTtgjOx+yDPiqg1306Cg9oseb754K+aoQxVcLHV6g9LBHwzJ/5JOuMwgIySITdAgFC
ubIbpWvwlOp6gmUBQ+6nyKihMOUk5qDhxj72aYR28anl3AmxmHreQ1QTbh4aAiXD64CZDWtcPaQB
YRlJvsLmQKLFrQ58+viQcpIjZKT9VWmQJzS3SQJRkcUeyxGrhQwBmzoTlEc848p539eLxFXRGA0O
bF/ClBWJqDGiu7fHQKtS9QBuBa753abrlPO8fdwohameYUDdBw2jx3s6wbLgKNjy8us/IwwHrTbq
+b3zN8rBGGp+zJWKMU8nPAGAMhaDIw2ToxpnwQEdOaeECD68sksLBTh8guEySvbSfLjimEgNRLXa
2hJ1BvgWP5krx9hgCKJPCYbgX7f5eplZFaneHMvV3YuVgrhyRgFmXpkOYsYuzc9p3oF1D6Q5V96Y
DSwPuvc74Bfo9NIStzJU2p2wUaHNRhGkDOkoSZrjfFrlnjPAElz3z5UIIhp7AeoaFB1WqKe4Knhv
kOYGpzv8r+zKM4H4vBOopqM6R02y3JfRmZAWuhNY1dggC29q4MJytwwpHDvd8qZ8AdysT1HlA0nv
Y3veGglxJiUFlNRbxFwCiMndW2zLEPYK1gkiWMG/E6BFrIsbqgntfgopPv6ECIK6yQe6xjTwNmUq
H8C5NgStgvcn8KEWpsTA+YC9bGw6q5eKCvKsxt5+Dlp/MFXXwg7eb9UjBfs9rkAti4V9MmLLLJXQ
Lc8FWH6vyEq1q+KIug5NEjWcvD9hTofV0Vy4V9QroOHeZy2zsyW45dFhzaseCRJZ/kz5KH35gGBR
XbpvVKyjJh8U5+ngBqNrlqj3mj3OzUSVzYjMTfdK+GkMZJXZINg5SqGn3yZTgRFWAM6o6Cz1TbAw
4+Bp54RVbpSDWXt6ZTzAO8fyPTAVuEOuBeg/2eoAqsoq5KDU2Jv74uutCP7yQcfNh/43SvWZ4fv+
NvLabRuEWDB0a9GYxa8Xq02x89FPdRTHsTQcUgBfSNZpBVvtoITnN/Sh2fYZjpoDsARjMYVcRoQ5
0poh0RZmJE4Vi1xUMzsqCkybS85eK0H4Hu13bo09AZYnjAHjIDpWvJIPqT1keR70dt4ccvpUi6Y7
iEwGx/YOwgoaAyylmf7QpBGEIsm9WNP0loOBONeJzqMn6rFYK+mmR48kH6sZ5j+ODmedB6ZU8ed6
CjrQ6R08yOeFT8KEELAiwQ3zb9yZh5Q2g17heyuSCVf5L0kEPma/AJhXIBgDRpSAsMFh7Q4rd08+
hu6FLsj3lNWEZwDvo8gOebsVVHfRU26F+D/zlMZezxUdONwtOZLpY/u8xfGOgQbWQOj5iAjMOkHq
6KVZ/09xuYGtFBHpClC76SYvMZtrq0pirI3wJxlwYziAvwdVmqGYZVatTP9OblY/CQSAMKQ8iilT
2DmVF+MrmmYXLyPnqN8w+yNLkO2RIKdgPfVcQ4EtQ8P2rO2FjjoJine6u4nya7IP9m4S4VOnernw
4ckgLsIRg9Sv8cM4+bV/e6NahTMZwFX7/okJ+FK2LGqWTIVhNoVjIrJoOdFd9fr7ICGU/wl0Jbnn
K5kf3Soh0nsSknIw4IogAL7NTCuEL8AOLxBiNfsEvQmZVBgIQ8yVgcN9vOPgjoExnF+OCaAfauI/
c2ZVhuEFjvztTSXAM/pDx9v7ydTS4EHCqHY4ggkQwmQruZk8Gl8anNXnY4SLCu7K+Tj0gjn+T250
dUTvYf8uXWMV4Enov1saU/aXIjuY/SZTvo/Z7hyv1p1GOVW2FeYL/ELjkyDfAspdnljZALTiNAUf
VaHLHQe6r/wQMou0P1BKX1qCNYfaMpLPpxrkxGEhc11uBr3PY+lfdEFmwUqqJve53P6PBGSWSxpb
mCcvlGK+PZ4GwEf/C5z9h/5zJwU8gzb5Lxo0O6rBe4ZrkrA5rEoxwo/K2bXmzQF7HjgbrCqG/6o2
KwVrxfP2COrv59MFf3ryEd+ghNhU2jFeD9NVPC4i1r+vDJ3JQBlvVtoXn08h4svOSOTrTmuSjo6F
L9cIM+FKaNiDsFTl8v2a6elI+uADzok9vpSJ6Zi2QvCRS8ogYof0EEfI+g2jxb+HTmtB7PCClhjc
9n/OnIC5HhTFdNf6JsiPGy5cSrmBYN+589iEtYDFZcze6MTP5ksXlMiAB9GO/bgsCPcigX4gtypT
Zx+CawknNYUWSgIwpvOJZOhwr2+5m/h06eMEkhNsLOPO+M7RFGptnRuU9VEjrRiwNdioHuEumHO+
Aif4fF1/6ecobAlaThU542cdFzVLnr08qR0tuveKYzk93Z0g7eOyFViF6i0J+9rlkmhBOK6aWbbG
BQkgnbrukIsN9OZy60lgfQNDnAOsWp64EeoBUeFvvrG0HlHuLaufoab4gxdIIsbJrfRhaGiH5KTy
b/s2j1YbytevWA7owI14ptQ3gh54ymj5vbn+UF0L5MXoO7DmJE/rrcDVd/JOmuXipkF98qwewvNz
OqKOqgpLbAAhkd7vWSl87qCElClkawzRrSKGjILLz+HgXaw40IlTfeP2/7/31cTSJT1A6WlLAtOf
NYzboLswYjvs3EtEqeNsq7EchS9LLwr3mzFFQZaf2kv2yuWHXXIBE3WALLLZUbmD3e+4pgZHqcXL
00fRM5CEhWm67N1PWt3pPInjTjZmmimdzk1CeohBMUPV8Q6eiUBNcNN3/xNy4WkK+h2EK+11XVp8
V9wJOdGsAkVB590fJdYV0oQGfJl4tdb7mwa+VCSffALYFXfiqC+t7QVHuwPuL7/GlgONjEE7oQfH
azRN3rKDFFnZZCDCA67XFQqQ0vfZN9prkVyzro87EPEAaFzHzCeOpDqF0JD7dth9TsOvLOWK+ZSg
JMj4tlccNuWUPo/vBBxv8VY6RpnkdYz6xsLLbtE496zLMdttFk7zGuwQxVK/jjcyXN0olEbzc5M3
j++QOhkdj8t9w1Gv45igLLmFGqEPMFZOB3b6BWZHrTiC6hRm7ojA1HLEu+y7h/bifrZGa4olVX7e
7cHRIRgbMDP7Rs8hruYxCHALEh4SLaIJhfcRa1rZRZagqdZzEPPCRPmvbwGsWmr3yMT6rtNlyBKP
q8o7Y+xLnpZ/R6k2Q65u55CmcIutxQtboMUDvcgyyv66iEHkC1FlyVv6K51g5EmmvE3ZtA+TMOaV
yXYlTC++7Qm3r336EWKkx5TftrEM7aI+eK1QXP7QrP59tUAPsuIJ0/gWPVYf9He7JhgxMJOGvxI5
HXPXYF0fHQQ+TeiHSeULbA03P730iJc15LXAHIZkCTE9GJZ1+z1pbjPG71Y/IzxmH6OtDM9OlLEO
xbo78uduXU5ENTD10u7JqS5LffP/JN3GSJW+KurLaqEXODPj2Z6lGVYGX8zPIHYBSNg6ynC+LFCg
S6gz0XHJuEKqmG/aPGwhoMYRtRGsdqIVUW3FYlTpMfa2kvXfPAiMSEpCao36r1mGO1bzGKTHxbHB
P0eWdXNFx27uKrcSxYZ74/+KQErfwzoz3cY8Ci+Zz3y5MgEoB/MmgApiUZ29JBqxc2al1FaZsuAO
Ky99Xc6blInN1d9ClK0P/qPA82G+oYEW6BYyFj+glEVzH+4pzwzdTaM/QD3gv9lPYeK/is6Whsul
Uuw7YGl0ExSciLGMLcmvhWzxRLI3ivGfg7clfiQ2DVJB1nVuWFvRLz4ZAscRDnOxGroKUstufHzi
/HL/dM6z5KFLvAFKrMNEiSqcdmdWLFgzvsUUGvaCOKtH7y/CF20LXJNmWHtjyFcU5vhBX9se7quJ
q7kxpG5pNc8kGbHJv9hewV5bvAy2Vg17FiJ+Im4L50tpr96NbsoHG66gYFvd+vK8QESy2aH3K4+U
1w/33fRIfh36PgEaX2EzYhQJBu+9utkpWgDRvmWMQpbhNKnqCA/Jne/X4+6uawfbzI+R4o1onp1Y
xUL+40HLeGb8D6T877u4W9hJXFzKukDHlKvPl/GIiIKXzs/xTuc+QVfksTxHq+H9cPDShJQA4DCc
/EQxN8woCBMzg8gssnmoVwtCigNNzQ3UtLwBZ/pNiNR4I4eKq1AxY7Vb9KXlbI9Slzmz6toqfuXF
3SuzynP5pj4C/ezEOiW3MM5zX40CjuKkM1mU8nykIYhS51z6Bu38McwltEvL6xVvl7phIcXXpulN
uOyVyiipWfyoYf24bypPyJL6KaR8asEIm59/d7+XkqNh55TRGHEo1TGpl5aneazEeNZ/ctuybtqt
Gqqn1HYZxtlNDOHW4AjJPj/NBxX3ve5P5OVRMUoLj63uc1NbYKdg67txZpkggGQkrdK9mS6kYTaB
UEveEgo00EVAokOioSQVkYfMoa7ehk2wSpzdUHxuRNh8um1CZk3tR1Kx04Nny8C7VK8dAPsX4l1T
ssP0x2exZPXc6NfGSMBNkCiz0bwU/KsGmaSMxieFEofCvubB+Nn4g2P9ZmkyjEXW/mPLDmpYOUot
9RP/X8FSdmo6COWYy7QrW53Da1KeHlMZt8nchSJ3BYmf1kkyL/fehHvTDXyvVXvWs225qFozgaOJ
U5qqb3Ca6Xk9LpjpFh7kNSdt0Y/QiJpeo6E31BiMrmsUlhGLL95pw+AHmCQ5iG9Ar+O0i7m6JK6e
VpudYt23/+jOVNeizjccEd9skNR+zc8dy/XYO5MKrfeSi4FbqctLbY7MUWxteuuxsAxmm7eSbCoI
Q/0JcXg2vmh5HAiU4DPE6Ovw7L8f8V5avW+xhhUU7Fshb1RGDccdIlqkCZul6Gt4LjBCqIxe6+wY
w75BbUPYqPMFJLDFknon43BZhvnvxiAco3Wtrghhw/yv2oN8OQHkjPgRXYMYFPkmwJbOhIodzwc2
2puv5DtW9BYOkrFluxYDmwFfzDhCp8mlgtwXr8lpjFUFBI/kAMU0LEIZQTg/1bd4c2/AxPxyyxUF
rr1ROWBvK3I3ooglNeYYxw7+RAQg0z51LI3V4W3T9WBxBgaGQrR8e0b3MxTWgjMNONYWiUpCMbX+
bx0Z4HgeMbsEG2b1yJ/QAJNKUcjEy7g9MXLeWkxOCDmW3wpSb2LhQWuZhNOoFvQrQnk42c0dWqdq
l3EtgwxpjBz2Nimr2dUk+tSbGmovnwfLP89BsrL56ik1EqxhWLs3DnHPF9yX/I1qv8hMc2VpH5v1
Cc0MKeFn4AizWtEIcVxfB2H5JHLYFrgaU3Gdo3BaGnzEMJMV56B+x5IAHsOyTLxow5O5hemCmctr
tRWOuKH/DxD6/lrfl0qVgujG4yToNq7+A9FJQFBy0LMwwouyMzlaNWeTqxYLNObZ0o1H/YCcLIOL
DYK4BDXz2aiA8D5hJVwfNiX8L7tCN1PgnKhhVW3Uw1mYqYiMV4H1z1X4Pm2mVLWR+rX8PH2ShUAr
rOd9t6m25pjlvcIqSrsCUArmxRc0f8UBE6Oi/lrg5umDlOzy9t4+M23PQjRfhuStsEUcbNrzgtdk
QOH1an59Y3mAuKXExc5XCxnBnQ32uO+Qkxu/HDos8XA8QpqfWLa9EiPMPfABrKvjBuzNh7tgdTdQ
nGsRC0j5RlipH19TPSUKLJ9mH3KbMj3gfcDBt/Saa2GTOT3+Y+UXauxhpFlJKLvUywuIkfVzWaV7
Ju/sBza0yY2NvSomF/y5mbeVA4yrjcmIq1tUZE1QlNBNoAd9pnmq5GBnNgNU7N5DlIW02yK3KjiU
iWzzcPFIKrfaiRfuvnYa6VAzJo9akVKb+cMxbvbDsx9KAVI7I9ckOs7rGGoKoHt5P3BtMV82PxGy
pfyKgIlAxI1Wty6kmph55LqbOMeryY7XfmePStwMgmxdW7yfMqCQ3qHCX62bfbhPZ80FzsTefFVS
yYwUhwyY/STbOBQMbeOTeN2/Bds592lfvXgQ5zIc48rrGAoVGsMsbQBdJdgEzpoat5OdTWg6pSiF
X+TsfNhcxJdpBdUGZ80e8ucXv8CiPMygN9pTrKjBgBcb0sdEm+65+2zw+ls+VOx19A5jut+iqcUN
bcKOTqYObkF0Iw4pkpmu+81oFdBZpkCesWSulwtttckg5g0JpftbZytRlvxbE7xtV2aU+ES961Lf
29zZ551qSxDgwvHNTjoJwwOoJQrUTKNF10nsf8PqMYg0/o2Lzq5bzqAic4UVGOmdTSxsxBGnb0ry
dWTW/Qf0jhZTYJRit65MrNNdbny625G/n7Vah2UXpPhs7kiMAaEddRs3bYXjxwCIDlHLTVY82OIE
H19/oI02QGckyDx3QaGgLTct8Lz9FPZ7q+9J8dkTvtKSQ+ItnwyldCaf0NZVKXfkzZqi/ld3NHf2
1mLjFbPRV83g82P3jtypifeFRp/DTf8w2mDn/nduh/Y6fZa0P6EuOq+eDZVY+udT26lcaZquPEFU
opsbNKsCfpzmhJVMalJgDJkqwhtkLC8YJt6KkjOdKFVnL5FzZjg6NHaminQcBIejyOMgj9xmOD4e
11n7sE3dPXAXev0SlJ4R+WNqRw3F5+SPdnaKadC9nzFbiAbfDphuXn/uGAw8lHx/Vlm3qw==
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
