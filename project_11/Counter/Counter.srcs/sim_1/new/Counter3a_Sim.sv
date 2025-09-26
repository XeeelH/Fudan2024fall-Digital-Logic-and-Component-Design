`timescale 1ns / 1ps
module Counter3a_Sim(  );
    logic clk, clr;
    logic [2:0] Q; 
    
    Counter3a C1(clk, clr, Q);
    
    initial
    begin
        clr = 1; #2; clr = 0;
    end
    
    always
    begin
        clk = 0; #5; clk = 1; #5;
    end
endmodule   