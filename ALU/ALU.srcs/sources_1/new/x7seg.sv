`timescale 1ns / 1ps

module x7seg( input  logic [31:0] data,
              input  logic        clk,
              input  logic        clr,
              input  logic [1:0]       display,
              output logic [6:0]  a2g,
              output logic [7:0]  an, //数码管使能
              output logic        dp ); //小数点
    
    logic [2:0] s;     
    logic [4:0] digit; 
    logic [19:0] clkdiv;
    
    assign dp = 1;           // DP off
    assign s = clkdiv[19:17];
    
    //7个数码管 7选1 (MUX44)
    always_comb
        if(display==2'b01) begin
            case(s) //全部数码管都能被点亮
            0:  digit = {0,data[3:0]};
            1:  digit = {0,data[7:4]};
            2:  digit = {1,data[11:8]};
            3:  digit = {0,data[15:12]};
            4:  digit = {1,data[19:16]};
            5:  digit = {0,data[23:20]};
            6:  digit = {1,data[27:24]};
            7:  digit = {0,data[31:28]};
            default: digit = {1,data[3:0]};
            endcase
       end
       else if(display==2'b10) begin
            case(s)//只有表示A、B，等于号和结果F的数码管被点亮
            0:  digit = {0,data[3:0]};
            2:  digit = {1,data[11:8]};
            5:  digit = {0,data[23:20]};
            7:  digit = {0,data[31:28]};
            default: digit = 5'b11111;
            endcase
      end
      else begin
        case(s)//只有表示A、等于号和结果F的数码管被点亮
        0:  digit = {0,data[3:0]};
        2:  digit = {1,data[11:8]};
        7:  digit = {0,data[31:28]};
        default: digit = 5'b11111;
        endcase
     end
    //7个数码管的使能
    always_comb
        case(s)
            0:  an = 8'b11111110; 
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            4:  an = 8'b11101111;
            5:  an = 8'b11011111;
            6:  an = 8'b10111111;
            7:  an = 8'b01111111; 
            default: an = 8'b11111111;
        endcase
        
    // 时钟分频器（20位二进制计数器）
   always @(posedge clk) begin
        clkdiv <= clkdiv + 1;      // 时钟分频器
    end
    
    //实例化 7段数码管
    Hex7Seg H7(.digit(digit), .a2g(a2g));    
endmodule
