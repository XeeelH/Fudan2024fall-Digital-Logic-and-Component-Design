`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/02 17:56:05
// Design Name: 
// Module Name: SVGA800x600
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


module SVGA800x600(
    input  logic clk, clr,
    output logic hSync, vSync,    //行同步信号, 场同步信号
    output logic [10:0] xPixel, yPixel, //行(800)、列(521)计数器
    output logic displayOn );     //是否处于可显示的范围？
     
    // horizontal constants
    localparam H_DISPLAY = 800; // horizontal display width 
    localparam H_SYNC    = 120; // horizontal sync width
    localparam H_BACK    =  56; // left border (back porch) 
    localparam H_FRONT   =  64; // right border (front porch) 
    // vertical constants
    localparam V_DISPLAY = 600; // vertical display height 
    localparam V_SYNC    =   6; // vertical sync lines
    localparam V_TOP     =  37; // vertical top border  
    localparam V_BOTTOM  =  23; // vertical bottom border  
    // derived constants
    localparam 
      H_SYNC_START = H_SYNC + H_BACK,                       //行显示后沿 = 176(120+56)
      H_SYNC_END   = H_SYNC + H_BACK + H_DISPLAY,           //行显示前沿 = 976(120+56+800)
      H_PIXELS     = H_SYNC + H_BACK + H_DISPLAY + H_FRONT, //行像素点数 = 1040(120+56+800+64)
      V_SYNC_START = V_SYNC + V_TOP,                        //场显示后沿 =  40(6+37)
      V_SYNC_END   = V_SYNC + V_TOP + V_DISPLAY,            //场显示前沿 = 640(6+37+600)
      V_LINES      = V_SYNC + V_TOP + V_BOTTOM + V_DISPLAY; //总行数 = 663(6+37+23+600)

    logic hMaxed, vMaxed;
    assign hMaxed = (xPixel == H_PIXELS-1) || clr;	// set when xPixel is maximum
    assign vMaxed = (yPixel == V_LINES -1) || clr;	// set when yPixel is maximum
     
    // horizontal position counter  
    always @(posedge clk)
    begin
        //行同步信号  [120~976)
        hSync <= (xPixel>=H_SYNC && xPixel<H_SYNC_END); 
        if(hMaxed)  xPixel <= 0;
        else        xPixel <= xPixel + 1;
    end  
    
    // vertical position counter  
    always @(posedge clk)
    begin
        //场同步信号 [6~640)
        vSync <= (yPixel>=V_SYNC && yPixel<V_SYNC_END); 
        if(hMaxed)
            if (vMaxed)  yPixel <= 0;
            else         yPixel <= yPixel + 1;
    end  
    
    //Enable displayOn when beam is in "safe" visible frame
    assign displayOn = ((xPixel>=H_SYNC_START) && // [176~
                        (xPixel< H_SYNC_END) &&   //  976)
                        (yPixel>=V_SYNC_START) && // [40~
                        (yPixel< V_SYNC_END));    //  640)
endmodule

