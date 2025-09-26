`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/08 16:33:22
// Design Name: 
// Module Name: OneSecond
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


module OneSecond(
    input  logic clk,clr,
    output logic OneSecond
    );
    
    parameter N = 100_000_000 - 1;
    logic [31:0] count;
    
    always_ff @(posedge clk,posedge clr)
        if(clr==1) count <= 0;
        else
        begin
            OneSecond <= 0;
            if(count < N) count <= count + 1;
            else
            begin
                count <= 0;
                OneSecond <= 1;
            end
        end
    
endmodule
