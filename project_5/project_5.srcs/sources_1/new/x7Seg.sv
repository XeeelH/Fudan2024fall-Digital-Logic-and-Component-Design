module x7Seg( input  logic [31:0] x,
              input  logic        clk,
              input  logic        clr,
              output logic [6:0]  a2g,
              output logic [7:0]  an, //数码管使能
              output logic        dp ); //小数点
    
    logic [2:0] s;     //选择后四个中的哪个数码管
    logic [3:0] digit;
    logic [19:0] clkdiv;
    


    assign dp = 1;           // DP off
    assign s = clkdiv[19:17];      //！必须改为[19:17],因为这里s已经是三位了

    
 //8个数码管 8选1 (MUX44)
    always_comb
        case(s)
            0:  digit = x[3:0];
            1:  digit = x[7:4];
            2:  digit = x[11:8];
            3:  digit = x[15:12];
            4:  digit = x[19:16];
            5:  digit = x[23:20];
            6:  digit = x[27:24];
            7:  digit = x[31:28];
            default: digit = x[3:0];
        endcase
        
         //8个数码管的使能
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
            default: an = 8'b11111110;
        endcase
    
        
     //时钟分频器（20位二进制计数器）
    always @(posedge clk, posedge clr)
      if(clr == 1) clkdiv <= 0;
      else         clkdiv <= clkdiv + 1;
    
    //实例化 7段数码管
    Hex7Seg s7(.x(digit), .a2g(a2g));    
endmodule

module Hex7Seg(input   logic [3:0] x,
              output  logic [6:0] a2g ); 
    
// a2g format {a, b, c, d, e, f, g} 
    always_comb
        case (x) 
            'h0: a2g = 7'b0000001; 
            'h1: a2g = 7'b1001111; 
//            'h2: a2g = 7'b0010010; 
//            'h3: a2g = 7'b0000110; 
//            'h4: a2g = 7'b1001100; 
//            'h5: a2g = 7'b0100100; 
//            'h6: a2g = 7'b0100000; 
//            'h7: a2g = 7'b0001111; 
//            'h8: a2g = 7'b0000000; 
//            'h9: a2g = 7'b0000100; 
//            'hA: a2g = 7'b0001000; 
//            'hB: a2g = 7'b1100000; 
//            'hC: a2g = 7'b0110001; 
//            'hD: a2g = 7'b1000010; 
//            'hE: a2g = 7'b0110000; 
//            'hF: a2g = 7'b0111000; 
        default: a2g = 7'b1111111; //全灭
        endcase 
endmodule
