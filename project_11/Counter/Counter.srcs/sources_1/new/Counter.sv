// ·­×ª
module Flip
   (input  logic clk,
    output logic q ); //reg 
        
    always @(posedge clk)
        q = ~q;                 
endmodule