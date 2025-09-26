`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/15 17:08:54
// Design Name: 
// Module Name: Hex7Seg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Hex7Seg(input  logic [3:0] data,
               output logic [6:0] a2g); 
   
    always_comb
    case (data) 
       'h0: a2g = 7'b1000000; 
       'h1: a2g = 7'b1111001; 
       'h2: a2g = 7'b0100100; 
       'h3: a2g = 7'b0110000; 
       'h4: a2g = 7'b0011001; 
       'h5: a2g = 7'b0010010; 
       'h6: a2g = 7'b0000010; 
       'h7: a2g = 7'b1111000; 
       'h8: a2g = 7'b0000000; 
       'h9: a2g = 7'b0010000; 
       'hA: a2g = 7'b0111111; //-
    default: a2g = 7'b0000001; //0
    endcase 
endmodule
