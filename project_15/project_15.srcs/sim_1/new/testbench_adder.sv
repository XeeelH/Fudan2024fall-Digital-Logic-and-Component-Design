`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/01/03 02:34:08
// Design Name: 
// Module Name: testbench_adder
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


module testbench_adder();

    logic CLK100MHZ,BTNC;
    logic BTNL,BTNR;
    logic [15:0] SW;
    logic [7:0] AN;
    logic [6:0] A2G;
    
    Top T(CLK100MHZ, BTNC, BTNL, BTNR, SW, AN, A2G);
    
    initial begin
        #0; BTNC <= 1;
        #2; BTNC <= 0;
        #2; BTNL <= 1; BTNR <= 1;
        #2; SW<=16'b00000100_00001000;
    end
    
    always begin
        CLK100MHZ <= 1; # 5; CLK100MHZ <= 0; # 5; end

endmodule
