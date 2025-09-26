`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/15 16:41:45
// Design Name: 
// Module Name: X7Seg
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


module X7Seg(
    input  logic [23:0] x,
    input  logic        clk, clr,
    output logic [6:0]  a2g,
    output logic [7:0]  an ); 
    
    logic [2:0] s; 
    logic [3:0] digit;
    logic [19:0] clkdiv;
    
    assign s = clkdiv[19:17];      
    
    always_comb
    case(s)
        0: digit = x[3:0];
        1: digit = x[7:4];
        2: digit = 4'b1010;
        3: digit = x[11:8];
        4: digit = x[15:12];
        5: digit = 4'b1010;
        6: digit = x[19:16];
        7: digit = x[23:20];
        default: digit = 4'b0000;
    endcase
    
   //7段数码管的使能
    always_comb
        case(s)
            0:  an = 8'b11111110; 
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            4:  an = 8'b11101111;
            5:  an = 8'b11011111;
            6:  an = 8'b10111111;
            7:  an = 8'b01111111; 
            default: an = 8'b11111111;
        endcase
    
    // 时钟分频器
    always_ff @(posedge clk, posedge clr)
    begin
      if(clr == 1)   clkdiv <= 0;
      else           clkdiv <= clkdiv + 1;
    end
    
    //实例化 7段数码管
    Hex7Seg s7(.data(digit), .a2g(a2g));    
endmodule
