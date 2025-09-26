`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/02 18:22:23
// Design Name: 
// Module Name: clk2MHz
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


module clk2MHz(
    input  logic clk100MHz,
    output logic clk2048kHz );
    
    // 100MHz / 2048kHz = 48.8
    localparam N = 49;  
    logic [5:0] count;  

    always @(posedge clk100MHz)
    begin
        clk2048kHz <= 0;
        if (count < N)  count <= count + 1;
        else
        begin
            clk2048kHz <= 1;
            count        <= 0;
        end
    end
endmodule
