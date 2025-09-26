`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/04 11:01:27
// Design Name: 
// Module Name: Traffic_Top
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


module Traffic_Top(
    input  logic CLK100MHZ,
    input  logic BTNC,
    output logic LED16_G,
    output logic LED16_R,
    output logic LED17_G,
    output logic LED17_R
    );
    
    logic one_second;
    
    OneSecond O1(
        .clk(CLK100MHZ),
        .clr(BTNC),
        .OneSecond(one_second)
    );
    
    Traffic T1(
        .onesecond(one_second),
        .clr(BTNC),
        .lightNS_G(LED16_G),
        .lightNS_R(LED16_R),
        .lightEW_G(LED17_G),
        .lightEW_R(LED17_R)
    );
    
endmodule
