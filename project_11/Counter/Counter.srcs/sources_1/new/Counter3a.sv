//3位异步(行波)二进制加法计数器
module Counter3a(input  logic clk, clr,
                 output logic [2:0] Q); 
    logic [2:0] D; 
   
    // D0触发器
    assign D[0] = ~Q[0];   
    always_ff @(posedge clk, posedge clr)
        if(clr==1) Q[0] <= 0;
        else       Q[0] <= #1 D[0]; 
    
    // D1触发器
    assign D[1] = ~Q[1];   
    always_ff @(posedge {~Q[0]}, posedge clr)
        if(clr==1) Q[1] <= 0;
        else       Q[1] <= #1 D[1]; 
    
    // D2触发器    
    assign D[2] = ~Q[2];   
    always_ff @(posedge {~Q[1]}, posedge clr)
        if(clr==1) Q[2] <= 0;
        else       Q[2] <= #1 D[2];                
endmodule