`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 17:53:47
// Design Name: 
// Module Name: x7Seg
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


module x7Seg(
    input  logic [7:0] state,
    input  logic        clk,
    output logic [6:0]  a2g,
    output logic [7:0]  an
    );
    
    logic [2:0] s;     
    logic [1:0] digit; 
    logic [19:0] clkdiv;
    
    assign s = clkdiv[19:17];
    
    //8个数码管 8选1 
    always_comb
            case(s) 
            0:  digit = state[1:0];
            1:  digit = state[3:2];
            2:  digit = state[5:4];
            3:  digit = state[7:6];
            default: digit = 2'b00;
            endcase
    //7段数码管的使能
    always_comb
        case(s)
            0:  an = 8'b11111110; 
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            default: an = 8'b11111111;
        endcase
        
    // 时钟分频器（20位二进制计数器）
   always @(posedge clk) begin
        clkdiv <= clkdiv + 1;      // 时钟分频器
    end
    
    //实例化 7段数码管
    Hex7Seg H7(.digit(digit), .a2g(a2g));    
endmodule
