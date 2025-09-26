module x7seg( input  logic       clk,
              input  logic [7:0] x,            
              output logic [6:0] a2g,
              output logic [7:0] an); 
    
    logic [2:0] s;//选择哪个数码管
    logic  digit;
    logic [19:0] clkdiv;  
    assign s = clkdiv[19:17];     
    
    //4个数码管 4选1 (MUX44)
    always_comb
        case(s)
            0:  digit = x[0];
            1:  digit = x[1];
            2:  digit = x[2];
            3:  digit = x[3];
            4:  digit = x[4];
            5:  digit = x[5];
            6:  digit = x[6];
            7:  digit = x[7];
        endcase
    
    //4个数码管的使能
    always_comb
        case(s)
            0:  an = 8'b1111_1110;
            1:  an = 8'b1111_1101;
            2:  an = 8'b1111_1011;
            3:  an = 8'b1111_0111;
            4:  an = 8'b1110_1111;
            5:  an = 8'b1101_1111;
            6:  an = 8'b1011_1111;
            7:  an = 8'b0111_1111;
        endcase
        
    // 时钟分频器（20位二进制计数器）
    always @(posedge clk)
      clkdiv <= clkdiv + 1;
    
    //实例化 7段数码管
    h7seg h7(.x(digit), .a2g(a2g));    
endmodule