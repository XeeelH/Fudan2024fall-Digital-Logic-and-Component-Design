`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/15 16:41:45
// Design Name: 
// Module Name: Clock_Top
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


module Clock_Top(
    input  logic       CLK100MHZ,
    input  logic       BTNC,
    output logic [7:0] AN,
    output logic [6:0] A2G
    );
    
    logic ONESECOND;
    logic [23:0] data;
    logic s_out,m_out;
    logic [7:0] s_counter,m_counter,h_counter;
    logic [9:0] s,m,h;
    
    OneSecond U1(
        .clk(CLK100MHZ),
        .clr(BTNC),
        .OneSecond(ONESECOND)
    );
    
    TimeCounter60 S1(
        .clk(ONESECOND),
        .clr(BTNC),
        .time_out(s_out),
        .time_counter(s_counter)
    );
    
    TimeCounter60 M1(
        .clk(s_out),
        .clr(BTNC),
        .time_out(m_out),
        .time_counter(m_counter)
    );
    
    TimeCounter24 H1(
        .clk(m_out),
        .clr(BTNC),
        .time_counter(h_counter)
    );
    
    Bin2BCD8bit S2(
        .b(s_counter),
        .p(s)
    );
    
    Bin2BCD8bit M2(
        .b(m_counter),
        .p(m)
    );
    
    Bin2BCD8bit H2(
        .b(h_counter),
        .p(h)
    );
    
    assign data = {h[7:0],m[7:0],s[7:0]};
    
    X7Seg X7(
        .x(data),
        .clk(CLK100MHZ),
        .clr(BTNC),
        .a2g(A2G),
        .an(AN)
    );
    
endmodule
