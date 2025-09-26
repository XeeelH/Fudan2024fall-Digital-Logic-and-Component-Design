`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/14 11:11:28
// Design Name: 
// Module Name: flasher_Top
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


module flasher_Top(
    input  logic [15:0] SW,
    input  logic        CLK100MHZ,
    output logic [15:0] LED
    );
    
    logic CLK3HZ;
    logic Q;
    
    clk3Hz(
        .clk100MHz(CLK100MHZ),
        .clk3Hz(CLK3HZ)
    );
    
    JK(
        .clk(CLK3HZ),
        .j(SW[15]),
        .k(SW[0]),
        .q(Q)
    );
    
    assign LED = {Q,~Q,Q,~Q,Q,~Q,Q,~Q,Q,~Q,Q,~Q,Q,~Q,Q,~Q};
    
endmodule
