`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 18:06:58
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


module Hex7Seg(
    input  logic [1:0] digit,
    output logic [6:0] a2g
    );
    
 always_comb
    begin
        case (digit) 
            2'b00: a2g = 7'b1111111;
            2'b01: a2g = 7'b1001111; 
            2'b10: a2g = 7'b1111001; 
            default: a2g = 7'b1111111; 
        endcase 
    end
endmodule

