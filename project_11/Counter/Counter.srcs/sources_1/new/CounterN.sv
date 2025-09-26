// N位 计数器: 行为描述
module CounterN
    #(parameter N = 8)
   (input  logic clk,
    input  logic clr,
    output logic [N-1:0] q ); 
        
    // N位 计数器
    always_ff @(posedge clk)
        if (clr==1) q <= 0;
        else        q <= q + 1;        
endmodule