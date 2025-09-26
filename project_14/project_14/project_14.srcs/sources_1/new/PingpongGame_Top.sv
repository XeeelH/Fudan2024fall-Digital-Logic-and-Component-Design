`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/02 17:48:06
// Design Name: 
// Module Name: PingpongGame_Top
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


module PingpongGame_Top(
    input  logic CLK100MHZ, BTND, //为了操作方便
    input  logic BTNR,
    input  logic BTNU, BTNC,    // 控制Bar上下
    output logic VGA_HS, VGA_VS,
    output logic [3:0] VGA_R, VGA_G, VGA_B,
    output logic AUD_PWM, // Open-drain output
    output logic AUD_SD // Analog filter ShutDown input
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
    
    // ROM : 给地址，就输出一个像素的12位颜色值
    Game_pic320x320 F1(.clka(clk50MHz), 
                    .addra(addr17),  // input [16:0]
                    .douta(data) );  // output [11:0]-12位颜色    
                    
    pingpong_screen_textBig P1(.clk(clk60Hz), .reset(BTND),
                    .btnUp(BTNU), .btnDown(BTNC),
                    .videoOn(displayOn), 
                    .pix_x(xPixel), .pix_y(yPixel), 
                    .red(VGA_R),         // Output ***
                    .green(VGA_G),       // Output ***
                    .blue(VGA_B),        // Output ***
                    .picData(data),
                    .picAddr17(addr17)); // Output   
                    
    // ROM：播放音乐
    music M1(.clk(CLK100MHZ),
             .audioData(AUD_PWM), .audioSD(AUD_SD));//output    
endmodule
