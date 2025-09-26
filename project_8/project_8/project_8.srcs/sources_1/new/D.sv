`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/18 23:29:31
// Design Name: 
// Module Name: D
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


// 正边沿触发的D触发器
module D (
    input logic clk,              // 时钟信号
    input logic d,                // D输入
    output logic q                // Q输出
);
    always_ff @(posedge clk) begin
        q <= d; // 在时钟上升沿更新Q的值
    end
endmodule
