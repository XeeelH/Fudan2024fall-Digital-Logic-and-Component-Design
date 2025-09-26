`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/25 11:06:41
// Design Name: 
// Module Name: BreakoutGame_Top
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


module BreakoutGame_Top(
    input  logic CLK100MHZ, BTND, //为了操作方便
    input  logic BTNR,
    input  logic BTNU, BTNC,    // 控制Bar上下
    output logic VGA_HS, VGA_VS,
    output logic [3:0] VGA_R, VGA_G, VGA_B
    );
    
    logic clk50MHz, displayOn,clk60Hz;
    logic [10:0] xPixel, yPixel;
    
    Clk50MHz C1(
        .clk_in1(CLK100MHZ),
        .reset(BTNR),
        .clk_out1(clk50MHz)
    );
    
    
    SVGA800x600 S1(.clk(clk50MHz), .clr(BTNR),       // Input
                  .hSync(VGA_HS), .vSync(VGA_VS),   // Output
                  .xPixel(xPixel), .yPixel(yPixel), // Output 
                  .displayOn(displayOn));   
                  
    clk60Hz C2(.clk(CLK100MHZ), .clr(BTND), .clk60Hz(clk60Hz));        
                  
    logic [16:0] addr17;
    logic [11:0] data;
           
    pingpong_screen_pic P1(.clk(clk60Hz), .reset(BTND),
                    .btnUp(BTNU), .btnDown(BTNC),
                    .videoOn(displayOn), 
                    .pix_x(xPixel), .pix_y(yPixel), 
                    .red(VGA_R),         // Output ***
                    .green(VGA_G),       // Output ***
                    .blue(VGA_B)      // Output ***
                   );                                             

endmodule
