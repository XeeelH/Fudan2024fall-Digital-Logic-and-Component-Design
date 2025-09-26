`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/02 10:53:19
// Design Name: 
// Module Name: Show_pic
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


module Show_pic(

    input  logic videoOn,
    input  logic [10:0] pix_x, pix_y, //扫描屏幕坐标
    output logic [3:0] red, green, blue, 
    input  logic [11:0] picData,  //每个像素用12位表示色彩
    output logic [16:0] picAddr17);//320x320=102,400bit.(2^17=131,072) 
     
    localparam 
       MAX_X = 800,  MAX_Y = 600,  
      // 屏幕参数
      H_SYNC    =  120, // horizontal sync width
      H_BACK    =  56, // left border (back porch) 
      H_SYNC_START = H_SYNC + H_BACK, //行显示后沿
      V_SYNC    =   6, // vertical sync lines
      V_TOP     =  37, // vertical top border  
      V_SYNC_START = V_SYNC + V_TOP; //场显示后沿 
         
    logic picOn; 
    logic [3:0] pic_r,  pic_g,  pic_b;

 



    // Game picture
    logic [10:0] C1, R1; //图片左上角坐标（C1, R1）
    assign C1 = (MAX_X - 320) / 2; //水平居中
    assign R1 = (MAX_Y - 320) / 2; //垂直居中
    
    logic [10:0] xPic, yPic; //图片内坐标
    assign xPic =  pix_x - H_SYNC_START - C1;
    assign yPic =  pix_y - V_SYNC_START - R1;
    
    // read picture data from ROM
    assign picAddr17 = 320 * yPic + xPic;
    
    assign picOn = ((pix_x > H_SYNC_START+C1) &&
 (pix_x < H_SYNC_START+C1+320) && (pix_y > V_SYNC_START+R1) && (pix_y < V_SYNC_START+R1+320));
    assign pic_r = picData[11:8]; // 4bits red 
    assign pic_g = picData[7:4];  // 4bits green
    assign pic_b = picData[3:0];  // 4bits blue  
        
    always_comb   // ===== rgb 输出 ======
        if (~videoOn) 
        begin
            red   = 4'b0000; // blank
            green = 4'b0000; // blank
            blue  = 4'b0000; // blank
        end
        else if (picOn)
        begin
            red   = pic_r;
            green = pic_g;
            blue  = pic_b;
        end
        else
        begin // gray background
            red   = 4'b1110; 
            green = 4'b1110; 
            blue  = 4'b1110; 
        end
endmodule
