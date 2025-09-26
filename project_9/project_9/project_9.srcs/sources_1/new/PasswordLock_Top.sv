`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/28 10:59:15
// Design Name: 
// Module Name: PasswordLock_Top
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


module PasswordLock_Top(
    input  logic       BTNU,//0
    input  logic       BTNL,//1
    input  logic       BTNR,//2
    input  logic       BTND,//3
    input  logic       BTNC,
    input  logic [7:0] SW,
    input  logic       CLK100MHZ,
    output logic       LED16_R,
    output logic       LED16_G,
    output logic [7:0] LED
    );
    
    logic CLK190HZ;
    logic CLK;
    logic [1:0] BTN;
    
    assign LED = SW;
    
    ClkDiv C1(
        .clk(CLK100MHZ),
        .clr(BTNC),
        .clk190Hz(CLK190HZ)
    );
    
    ClockPulse C2(
        .clk(CLK190HZ),
        .clr(BTNC),
        .inPulse(BTNU | BTNL | BTNR | BTND),
        .outPulse(CLK)
    );
    
    always_comb
        case({BTND,BTNR,BTNL,BTNU})
            4'b1000 : BTN = 2'b11;
            4'b0100 : BTN = 2'b10;
            4'b0010 : BTN = 2'b01;
            4'b0001 : BTN = 2'b00;
            default : BTN = 2'b00;
        endcase
    
    PasswordLock L1(
        .btn(BTN),
        .clk(CLK),
        .clr(BTNC),
        .sw(SW),
        .fail(LED16_R),
        .pass(LED16_G)
    );
    
endmodule
