// 4Î»¼Ä´æÆ÷: ĞĞÎªÃèÊö
module Reg4Bits(
    input  logic clk,
    input  logic load,
    input  logic [3:0] D,
    output logic [3:0] Q ); 
    
    always_ff @ (posedge clk)
        if(load==1)  Q <= D;
endmodule