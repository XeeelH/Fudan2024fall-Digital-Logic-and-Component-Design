`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/12 11:38:09
// Design Name: 
// Module Name: Add_Top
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


module Add_Top(
    input  logic [15:0] SW,
    input  logic        CLK100MHZ,
    output logic [15:0]  LED,
    output logic [6:0]  A2G,
    output logic [7:0]  AN
    );
 
    logic C4;
    logic [7:0] S;
    logic [9:0] P1;
    logic [9:0] P2;
    logic [9:0] P3;
    logic [7:0] P1_;
    logic [7:0] P3_;
    logic [25:0] X;
    
    assign LED = SW;
    
    Adder_74LS283 A1(
        .a(SW[15:12]),
        .b(SW[7:4]),
        .c0(C4),
        .s(S[7:4])
    );
    
    Adder_74LS283 A2(
        .a(SW[11:8]),
        .b(SW[3:0]),
        .c0(0),
        .s(S[3:0]),
        .c4(C4)
    );
    
    Bin2BCD B1(
        .b(SW[15:8]),
        .p(P1)
    );
    
    Bin2BCD B2(
        .b(S),
        .p(P2)
    );
    
    Bin2BCD B3(
        .b(SW[7:0]),
        .p(P3)
    );
    
    always_comb
    if(P1[9:8])
        begin
        P1_ = 8'b10011001;
        end
    else
        P1_ = P1[7:0];
        
    always_comb
    if(P3[9:8])
        P3_ = 8'b10011001;
    else
        P3_ = P3[7:0];
    
    assign X = {P1_,P3_,P2};
    
    x7seg(
        .data(X),
        .clk(CLK100MHZ),
        .a2g(A2G),
        .an(AN)
    );
    
    
endmodule
