`timescale 1ns / 1ps
module iROM_Sim( );
   logic  clk;
   logic  [5:0] a;
   logic [31:0] spo;
   
   //สตภýปฏ
   iRom imem (
      .a(a),      // input wire [5 : 0] a
      .clk(clk),  // input wire clk
      .spo(spo)); // output wire [31 : 0] spo

   initial begin
      a = 0;    clk = 0;
   end
   
   always #10 clk = ~clk;
   
   initial begin
      #40 a = 1;
      #30 a = 2; 
   end
endmodule