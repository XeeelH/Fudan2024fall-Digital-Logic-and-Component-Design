// 4位移位寄存器
module ShiftReg(
    input  logic clk, clr,
    input  logic dataIn,
    output logic [3:0] q ); 
    
    always_ff @(posedge clk, posedge clr)
    begin
        if(clr == 1) q <= 0;
        else
        begin                 //如果用=赋值则错
            q[3]   <= dataIn; // q[3] = dataIn;
            q[2:0] <= q[3:1];   
            // 等价于           
            // q[2]<=q[3];       q[2] = q[3];
            // q[1]<=q[2];       q[1] = q[2];
            // q[0]<=q[1];       q[0] = q[1];
        end
    end
endmodule