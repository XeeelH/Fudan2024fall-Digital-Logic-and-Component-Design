`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/14 11:14:12
// Design Name: 
// Module Name: JK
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


module JK(input  logic clk,
          input  logic j, k,
          output logic q); 

    logic and1_out; 
    logic and2_out; 
    logic or_out;   

    assign and1_out = j & ~q;
    assign and2_out = ~k & q;
    assign or_out = and1_out | and2_out;


    D(
        .clk(clk),
        .d(or_out),
        .q(q)
        );
endmodule
