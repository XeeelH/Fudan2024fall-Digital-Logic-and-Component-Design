`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/02 10:39:50
// Design Name: 
// Module Name: Show_Pic_Top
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


module Show_Pic_Top(
    input  logic CLK100MHZ,
    input  logic BTNR,
    output logic VGA_HS, VGA_VS,
    output logic [3:0] VGA_R, VGA_G, VGA_B
    );
    
    logic clk50MHz, displayOn;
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
    
    logic [16:0] addr17;
    logic [11:0] data;
    
    // ROM : 给地址，就输出一个像素的12位颜色值
    Game_pic347x261 F1(.clka(clk50MHz), 
                    .addra(addr17),  // input [16:0]
                    .douta(data) );  // output [11:0]-12位颜色    
                    
    Show_pic P1(    .videoOn(displayOn), 
                    .pix_x(xPixel), .pix_y(yPixel), 
                    .red(VGA_R),         // Output ***
                    .green(VGA_G),       // Output ***
                    .blue(VGA_B),        // Output ***
                    .picData(data),
                    .picAddr17(addr17)); // Output       
endmodule
