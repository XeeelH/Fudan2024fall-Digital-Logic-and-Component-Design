module Comp4task(
    input  logic [3:0] x,
    input  logic [3:0] y,
    output logic Great,
    output logic Equal,
    output logic Less );
    
    //内部变量
    logic [4:0] G;
    logic [4:0] L;
    logic [4:0] E;
    integer i;
    
    always_comb  //always中不能有实例化语句！
    begin
        G[0] = 0;
        L[0] = 0;
        for(i=0; i<4; i=i+1)
            comp1bit(x[i], y[i], G[i], L[i], G[i+1], L[i+1], E[i+1]);
        
        Great = G[4];
        Equal = E[4];
        Less  = L[4];
    end
    
    // 创建一个任务(task)
    task comp1bit(
        input  logic x,
        input  logic y,
        input  logic Gin,
        input  logic Lin,
        output logic Gout,
        output logic Lout,
        output logic Eout );
    begin
        Gout = x & ~y | x & Gin | ~y & Gin;
        Eout = ~x & ~y & ~Gin & ~Lin | x & y & ~Gin & ~Lin;
        Lout = ~x & y | ~x & Lin | y & Lin;
    end
    endtask
endmodule