`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/02 10:59:01
// Design Name: 
// Module Name: Music_on_Top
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

module Music_on_Top(
    input  logic CLK100MHZ,
    output logic AUD_PWM, // Open-drain output
    output logic AUD_SD); // Analog filter ShutDown input
    
     // ROM£∫≤•∑≈“Ù¿÷
    music M1(.clk(CLK100MHZ),
             .audioData(AUD_PWM), .audioSD(AUD_SD));//output    
endmodule
