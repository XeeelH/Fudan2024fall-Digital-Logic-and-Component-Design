module x7seg( input  logic [31:0] data,
              input  logic        clk,
              input  logic        clr,
              output logic [6:0]  a2g,
              output logic [7:0]  an, //数码管使能
              output logic        dp ); //小数点
    
    logic [2:0] s;     //选择哪个数码管，声明了一个三位宽的信号s，111为7，故最多可以控制八个数码管
    logic [3:0] digit; //4位宽信号，用于储存当前数码管需要显示的数字，可表示0到9和A到F这16个数据
    logic [19:0] clkdiv;
    
    assign dp = 1;           // DP off
    assign s = clkdiv[19:17];// count every 10.4ms ，取出三位进行选择，使s的值在0到7之间变化    
    
    //7个数码管 7选1 (MUX44)
    always_comb
        case(s)
            0:  digit = data[3:0];
            1:  digit = data[7:4];
            2:  digit = data[11:8];
            3:  digit = data[15:12];
            4:  digit = data[19:16];
            5:  digit = data[23:20];
            6:  digit = data[27:24];
            7:  digit = data[31:28];
            default: digit = data[3:0];
        endcase
    
    //7个数码管的使能
    always_comb
        case(s)
            0:  an = 8'b11111110; //表只有第1个数码管被使能
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            4:  an = 8'b11101111;
            5:  an = 8'b11011111;
            6:  an = 8'b10111111;
            7:  an = 8'b01111111; //表只有第8个数码管被使能
            
            default: an = 8'b11111110;
        endcase
        
    // 时钟分频器（20位二进制计数器）
    always @(posedge clk, posedge clr)
      if(clr == 1) clkdiv <= 0;
      else         clkdiv <= clkdiv + 1;
    
    //实例化 7段数码管
    Hex7Seg H7(.digit(digit), .a2g(a2g));    
endmodule