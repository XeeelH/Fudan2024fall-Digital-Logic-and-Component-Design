`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/14 11:55:53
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


module Hex7Seg(input   logic [4:0] digit,
              output  logic [6:0] a2g ); 
    
    // a2g format {a, b, c, d, e, f, g} 
    always_comb
    begin
        case (digit) 
            5'b00000: a2g = 7'b0000001; 
            5'b00001: a2g = 7'b1001111; 
            5'b00010: a2g = 7'b0010010; 
            5'b00011: a2g = 7'b0000110; 
            5'b00100: a2g = 7'b1001100; 
            5'b00101: a2g = 7'b0100100; 
            5'b00110: a2g = 7'b0100000; 
            5'b00111: a2g = 7'b0001111; 
            5'b01000: a2g = 7'b0000000; 
            5'b01001: a2g = 7'b0000100; 
            5'b01010: a2g = 7'b0001000; 
            5'b01011: a2g = 7'b1100000; 
            5'b01100: a2g = 7'b0110001; 
            5'b01101: a2g = 7'b1000010; 
            5'b01110: a2g = 7'b0110000; 
            5'b01111: a2g = 7'b0111000; 
            5'b10000: a2g = 7'b1110110; // =
            5'b10001: a2g = 7'b1001110; // +
            5'b10010: a2g = 7'b1111110; //-
            default: a2g = 7'b1111111; 
        endcase 
    end
endmodule

