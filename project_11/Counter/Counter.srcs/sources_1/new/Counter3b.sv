// 3位计数器: 行为描述
module Counter3b(
    input  logic clk, clr,
    output logic [2:0] Q ); 
        
    // 3位计数器
    always_ff @(posedge clk, posedge clr)
        if(clr==1) Q <= 0;
        else       Q <= Q + 1;        
endmodule