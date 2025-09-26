`timescale 1ns / 1ps
module _74LS161set0_Sim(   );
//    logic Clk;
//    logic Clear_n;          //异步复位
//    logic LD_n;             //并行输入控制端
//    logic P, T;             //使能
//    logic [3:0] D, Q ; 

    logic Clk;
    logic Clr;  
    logic [3:0] Q ; 
    
    _74LS161set0 U1(Clk, Clr,   Q);
    
    initial
    begin
        Clr = 0; 
        #2; Clr = 1;
    end
    
    always
    begin
        Clk = 0; #5; Clk = 1; #5;
    end
    
endmodule