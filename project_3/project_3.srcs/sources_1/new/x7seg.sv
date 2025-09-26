module x7seg( input  logic [15:0] data,
              input  logic        clk,
              output logic [6:0]  a2g,
              output logic [7:0]  an );
    
    logic [1:0] s;     
    logic [3:0] digit; 
    logic [19:0] clkdiv;
    
    assign s = clkdiv[19:18];
    
    always_comb
        case(s)
            0:  digit = data[3:0];
            1:  digit = data[7:4];
            2:  digit = data[11:8];
            3:  digit = data[15:12];
            default: digit = 'dx;
        endcase
        
      always_comb
        case(s)
            0:  an = 8'b11111110; //表只有第1个数码管被使能
            1:  an = 8'b11111101;
            2:  an = 8'b11111011;
            3:  an = 8'b11110111;
            
            default: an = 8'b11111111;
        endcase  
        
      always @(posedge clk) begin
        clkdiv <= clkdiv + 1;      // 时钟分频器
    end
      
      Hex7Seg H7(.digit(digit), .a2g(a2g));        
endmodule
              