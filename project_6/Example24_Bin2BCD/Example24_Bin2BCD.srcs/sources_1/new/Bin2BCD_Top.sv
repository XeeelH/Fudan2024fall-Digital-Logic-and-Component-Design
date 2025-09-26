module Bin2BCD_Top(
    input  logic CLK100MHZ,
    input  logic [7:0] SW,
    output logic [7:0] LED,
    output logic [6:0] A2G,
    output logic [3:0] AN );
    
    logic [15:0] data;
    logic [9:0]  p; 
    
    assign LED = SW;
       
    // 转十进制值数
    Bin2BCD8bit B8(.b(SW), .p(p));
    
    // 输出数据
    assign data = {6'b00_0000, p};
    
    x7seg X7(.x(data),
             .clk(CLK100MHZ),
             .a2g(A2G),
             .an(AN) ) ;
endmodule