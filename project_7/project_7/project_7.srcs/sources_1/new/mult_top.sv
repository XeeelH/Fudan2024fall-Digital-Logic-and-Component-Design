`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/21 11:26:42
// Design Name: 
// Module Name: mult_top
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


module mult_top(
    input  logic [15:0] SW,
    input  logic        CLK100MHZ,
    output logic [15:0] LED,
    output logic [7:0]  AN,
    output logic [6:0]  A2G
    );
    
    logic [7:0] P,p;
    logic [15:0] DATA;
    
    assign LED = SW;
    
    mult_gen_0 mt(
        .CLK(CLK100MHZ),
        .A(SW[15:12]),
        .B(SW[3:0]),
        .P(P)
    );
    
    Bin2BCD (
        .b(P),
        .p(p)
    );
    
    assign DATA = {SW[15:12],SW[3:0],p};
    
    x7seg (
        .data(DATA),
        .clk(CLK100MHZ),
        .a2g(A2G),
        .an(AN)
    );
    
endmodule
