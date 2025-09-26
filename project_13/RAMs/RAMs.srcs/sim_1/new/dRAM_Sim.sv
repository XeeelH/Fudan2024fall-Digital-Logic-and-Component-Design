`timescale 1ns / 1ps
module dRAM_Sim( );
    logic        clk,  writeEn;
    logic [5 :0] addr;
    logic [31:0] Data;
    logic [31:0] ReadData;

    dRAM d0 (
      .a(addr),      // input wire [5 : 0] a
      .d(Data),      // input wire [31 : 0] d
      .clk(clk),     // input wire clk
      .we(writeEn),  // input wire we
      .spo(ReadData) // output wire [31 : 0] spo
     );
     
    initial begin
        clk = 0; writeEn = 0; addr = 0;
        #60 Data = 32'h12345678;
        #10 writeEn = 1; 
    end

    always #10 clk = ~clk;
endmodule