`timescale 1ns / 1ps
module JohnsonCounter_Sim( );
    logic clk, clr;
    logic [3:0] Q; 
    
    JohnsonCounter C1(clk, clr, Q);
    
    initial
    begin
        #2; clr = 0; #2; clr = 1;
    end
    
    always
    begin
        clk = 0; #5; clk = 1; #5;
    end
endmodule