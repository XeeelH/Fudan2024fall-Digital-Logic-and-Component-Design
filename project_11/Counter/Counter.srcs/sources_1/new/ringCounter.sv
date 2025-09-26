// 环形计数器
module ringCounter(
    input  logic clk, clr,
    output logic [3:0] Q); 
    
    logic [3:0] D; 

    assign D[0] = Q[3];
    assign D[1] = Q[0];   
    assign D[2] = Q[1]; 
    assign D[3] = Q[2];     
            
    // 4个D触发器
    always_ff @(posedge clk, negedge clr)
        if(clr==0) Q <= 4'b0001; //预置1
        else       Q <= D;    
endmodule