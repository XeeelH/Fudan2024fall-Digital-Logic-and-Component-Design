`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 17:39:01
// Design Name: 
// Module Name: Heartbeat_Top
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


module Heartbeat_Top(
    input  logic CLK100MHZ,
    input  logic BTNC,
    output logic [7:0] AN,
    output logic [6:0] A2G
    );
    
    logic one_second;
    
    OneSecond O2(
        .clk(CLK100MHZ),
        .clr(BTNC),
        .OneSecond(one_second)
    );
    
    Heartbeat H1(
        .OneSecond(one_second),
        .clk(CLK100MHZ),
        .clr(BTNC),
        .an(AN),
        .a2g(A2G)
    );
    
endmodule
