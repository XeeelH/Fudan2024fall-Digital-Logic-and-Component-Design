// 4Î»¼Ä´æÆ÷
module Reg4Bit2(
    input  logic clk,
    input  logic load,
    input  logic [3:0] D,
    output logic [3:0] Q ); 
    
    logic [3:0] d;
    
    assign d = Q & {4{~load}} | D & {4{load}};
    
    // D´¥·¢Æ÷
    always_ff @ (posedge clk)
        Q <= d;
endmodule