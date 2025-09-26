`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/25 11:57:43
// Design Name: 
// Module Name: clk60Hz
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


module clk60Hz(
    input  logic clk,
    input  logic clr,
    output logic clk60Hz );  
    
    localparam N = 1_666_666; // 100MHz ==> 60Hz  
    logic [31:0] q;  
    // 2-bit counter
    always @(posedge clk, posedge clr)
        if(clr==1)  q <= 0;
        else       
        begin
            clk60Hz <= 0; //³õÖµ
            if (q<N)  q <= q + 1;
            else
            begin
                q <= 0;
                clk60Hz <= 1; 
            end
        end
endmodule
