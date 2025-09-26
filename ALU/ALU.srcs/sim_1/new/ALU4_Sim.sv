`timescale 1ns / 1ps
module ALU4_Sim(  );
    logic [15:0] SW,LED;
    logic [6:0] a2g;
    logic Cin,dp;
    logic [7:0] an;
    logic [0:0] clk;
    
    ALU4 A4(clk,SW,a2g,dp,an,LED); //สตภýปฏ
    
    initial
    clk=0;
        always #1 clk = 
    begin
        
    end
endmodule