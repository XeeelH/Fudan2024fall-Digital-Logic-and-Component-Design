`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/23 12:01:16
// Design Name: 
// Module Name: Leap2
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


module Leap2(
    input  logic [15:0] data,
    output logic        led16_g,
    output logic        led16_r
    );
    
    logic a,b,c,y;
    
    assign a = !data[4]&&!data[1]&&!data[0]||data[4]&&data[1]&&!data[0];
    assign b = !data[7]&&!data[6]&&!data[5]&&!data[4]&&!data[3]&&!data[2]&&!data[1]&&!data[0];
    assign c = b&&(!data[12]&&!data[9]&&!data[8]||data[12]&&data[9]&&!data[8]);
    assign y = a&&!b||c;
    
    always_comb
    if(y)
        begin
            led16_g = 1;//ÂÌµÆÁÁ
            led16_r = 0;
        end
    else
        begin
            led16_g = 0;
            led16_r = 1;
        end     
endmodule
