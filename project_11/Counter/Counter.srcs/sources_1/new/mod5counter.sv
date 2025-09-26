// 模-5 计数器: 行为描述
module Mod5Counter(
    input  logic clk,
    input  logic clr,
    output logic [2:0] q ); //reg 
        
    // 模-5 计数器
    always @(posedge clk, posedge clr)
        if     (clr==1) q <= 0;
        else if(q==4)   q <= 0;
        else            q <= q + 1;        
endmodule