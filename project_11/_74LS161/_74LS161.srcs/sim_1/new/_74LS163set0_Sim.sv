`timescale 1ns / 1ps
module _74LS163set0_Sim(   );
    logic Clk;
    logic Clr;  
    logic [3:0] Q ; 
    
    _74LS163set0 U1(Clk, Clr,   Q);
    
    initial
    begin
        Clr = 0;     #7; Clr = 1;
    end
    
    always
    begin
        Clk = 0; #5; Clk = 1; #5;
    end
    
endmodule