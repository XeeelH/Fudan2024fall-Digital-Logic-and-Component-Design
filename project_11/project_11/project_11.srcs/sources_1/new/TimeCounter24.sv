`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/15 17:39:22
// Design Name: 
// Module Name: TimeCounter24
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


module TimeCounter24(
    input  logic       clk,
    input  logic       clr,
    input  logic       time_in,
    output logic       time_out,
    output logic [7:0] time_counter
    );
    
    always_ff @(posedge clk, posedge clr)
    begin
        if(clr) begin time_out <= 0; time_counter <= 8'b00000000; end
        else
            begin
                if(time_counter < 8'b00010111) begin time_out <= 0; time_counter <= time_counter+1; end
                else if(time_counter == 8'b00010111)  begin time_out <= 1; time_counter <= 8'b00000000; end
            end
    end 
    
endmodule
