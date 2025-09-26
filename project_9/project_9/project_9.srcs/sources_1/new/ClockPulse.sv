`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/28 11:30:33
// Design Name: 
// Module Name: ClockPulse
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


module ClockPulse(
    input  logic clk,
    input  logic clr,
    input  logic inPulse,
    output logic outPulse
    );
    
    logic delay1, delay2, delay3, delay4;
    
    always_ff @(posedge clk, posedge clr)
    begin
        if(clr) begin
            delay1 <= 0;
            delay2 <= 0;
            delay3 <= 0;
            delay4 <= 0;
        end
        else begin
            delay1 <= inPulse;
            delay2 <= delay1;
            delay3 <= delay2; 
            delay4 <= delay3;     
       end
    end
    
    assign outPulse = delay1 & delay2 & delay3 & ~delay4;
    
endmodule
