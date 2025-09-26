`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/01/01 18:26:39
// Design Name: 
// Module Name: imem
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


module imem(
    input  logic [5:0] a,
    output logic [31:0] rd
    );
    
    logic [31:0] RAM[63:0];
    
    initial
      $readmemh("D:/Desktop/Vivado_project/project_15/TestIO.dat" ,RAM); // "D:/Desktop/Vivado_project/project_15/memfile.dat"  "D:/Desktop/Vivado_project/project_15/test.dat"
      
    assign rd = RAM[a];
    
endmodule
