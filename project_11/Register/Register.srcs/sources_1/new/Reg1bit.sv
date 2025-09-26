// 1Î»¼Ä´æÆ÷
module Reg1bit(
    input  logic clk,
    input  logic load,
    input  logic clr,
    input  logic inp0,
    output logic q0 ); 
    
    logic D;
    
    assign D = q0 & ~load | inp0 & load;
    
    // D´¥·¢Æ÷
    always_ff @ (posedge clk, posedge clr)
        if(clr == 1) q0 <= 0;
        else         q0 <= D;
endmodule