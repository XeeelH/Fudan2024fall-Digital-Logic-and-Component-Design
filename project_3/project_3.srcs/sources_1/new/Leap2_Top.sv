`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/23 11:58:01
// Design Name: 
// Module Name: Leap2_Top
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


module Leap2_Top(
    input  logic        CLK100MHZ,
    input  logic [15:0] SW,
    output logic [15:0] LED,
    output logic        LED16_G,
    output logic        LED16_R,
    output logic [6:0]  A2G,
    output logic [7:0]  AN,
    output logic        DP
    );
    
    logic [15:0] x;
    
    assign x = SW;
    assign LED = SW;
    
    Leap2 L2(.data(x),
             .led16_g(LED16_G),
             .led16_r(LED16_R) );
             
    x7seg X7(.data(x), 
             .clk (CLK100MHZ),
             .a2g (A2G),
             .an  (AN) );
endmodule
