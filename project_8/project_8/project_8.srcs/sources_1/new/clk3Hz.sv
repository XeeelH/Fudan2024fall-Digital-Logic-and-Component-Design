`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/14 11:18:33
// Design Name: 
// Module Name: clk3Hz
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


module clk3Hz(
    input  logic clk100MHz,
    output logic clk3Hz
    );
    
    logic [25:0] count;
    
    always @(posedge clk100MHz)
        count <= count+1;
        
    assign clk3Hz = count[25];
        
endmodule
