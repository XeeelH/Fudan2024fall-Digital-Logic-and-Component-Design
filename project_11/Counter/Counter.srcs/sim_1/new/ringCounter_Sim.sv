`timescale 1ns / 1ps
module ringCounter_Sim(  );
    logic clk, clr;
    logic [3:0] Q; 
    
    ringCounter C1(clk, clr, Q);
    
    initial
    begin
        #2; clr = 0; #2; clr = 1;
    end
    
    always
    begin
        clk = 0; #5; clk = 1; #5;
    end
endmodule