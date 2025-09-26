// 利用移位 LED从右向左一个一个被点亮
module OneByOne(input logic        clk, reset,
               output logic [15:0] led );  
               
    always_ff @(posedge clk, negedge reset)
        if(!reset) led <= 16'b0000_0000_0000_0001;
        else       led <= {led[14:0], led[15]};               
endmodule
