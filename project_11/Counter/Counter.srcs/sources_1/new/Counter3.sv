// 3位计数器（D触发器）
module Counter3(input  logic clk, clr,
                output logic [2:0] Q); 
    
    logic [2:0] D; 
    assign D[2] = ~Q[2] &  Q[1] & Q[0]
                 | Q[2] & ~Q[1]
                 | Q[2] & ~Q[0];                 
    assign D[1] = ~Q[1] & Q[0] | Q[1] & ~Q[0];    
    assign D[0] = ~Q[0];
    
    // 3个D触发器
    always_ff @(posedge clk)
        if(clr==1) Q <= 0;
        else       Q <= D;        
endmodule