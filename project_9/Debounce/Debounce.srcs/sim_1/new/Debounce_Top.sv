`timescale 1ns / 1ps
module Debounce_Sim(  );
    logic clk, clr, inp, outp;
    // 实例化
    Debounce D1(clk, clr, inp, outp);
    
    always  //时钟
    begin
        clk = 1; #10; clk = 0; #10;
    end
     
    initial  //输入值
    begin
        clr = 0; inp = 0;
        #50; inp = 1; #30; inp = 0;
        #10; inp = 1; #15; inp = 0;
        #20; inp = 1; #120;inp = 0;
        #25; inp = 1; #10; inp = 0;
    end  
endmodule