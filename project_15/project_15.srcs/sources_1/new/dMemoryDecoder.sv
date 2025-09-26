`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/01/03 02:50:14
// Design Name: 
// Module Name: dMemoryDecoder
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


module dMemoryDecoder(
    input  logic clk,
    input  logic writeEN,
    input  logic [7:0] addr,
    input  logic [31:0] writeData,
    output logic [31:0] readData,
    input  logic reset,
    input  logic btnL,
    input  logic btnR,
    input  logic [15:0] switch,
    output logic [7:0] an,
    output logic [6:0] a2g
    );
    
    logic pRead, pWrite, mWrite;
    assign pRead = (addr[7] == 1'b1) ? 1 : 0;
    assign pWrite = (addr[7] == 1'b1) ? writeEN : 0;
    assign mWrite = writeEN & (addr[7] == 1'b0);
    
    logic [31:0] readData1, readData2;
    
    logic [11:0] led;
    
    dmem dmem(
        .clk(clk),
        .we(mWrite),
        .a(addr), 
        .wd(writeData),
        .rd(readData1)
    );
    
    IO io(
        .clk(clk),
        .reset(reset),
        .pRead(pRead),
        .pWrite(pWrite),
        .addr(addr[3:2]),
        .pWriteData(writeData[11:0]),
        .pReadData(readData2),
        .buttonL(btnL),
        .buttonR(btnR),
        .switch (switch),
        .led(led)
    );
    
    assign readData = (addr[7] == 1'b1) ? readData2 : readData1;
    
     x7seg x7(
        .reset(reset),
        .data({switch,4'b0000,led}),
        .an(an),
        .a2g(a2g),
        .clk(clk)
    );
    
endmodule
