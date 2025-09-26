module Adder(
    input  logic [7:0] a, b,
    input  logic       clk,
    output logic [8:0] sum );
    
    add8 a8( .A(a),  .B(b),   
             .CLK(clk), 
             .S(sum)  );
endmodule