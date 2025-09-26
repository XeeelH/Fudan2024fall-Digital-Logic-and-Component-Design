module Graycode_translator2(
    input  logic CLK100MHZ,
    input  logic [15:12] SW,
    output logic [15:12] LED,
    output logic [6:0] A2G,
    output logic [7:0] AN,
    output logic       DP);
    
    logic [31:0] out;
    logic [3:0] Bin;
    logic [3:0] Gray;

    assign Bin[3:0] = SW[15:12];
    assign LED = SW;
    
    transform2 Trans(
        .Bin(Bin[3:0]),
        .Gray(Gray[3:0]));
    
    assign out = {{3'b0,{Bin[3]}}, {3'b0,{Bin[2]}}, {3'b0,{Bin[1]}}, {3'b0,{Bin[0]}}, {3'b0,{Gray[3]}}, {3'b0,{Gray[2]}}, {3'b0,{Gray[1]}}, {3'b0,{Gray[0]}} };
    
    x7Seg X7(.x(out),
             .clk(CLK100MHZ),
             .clr(0),
             .a2g(A2G),
             .an(AN),
             .dp(DP));
endmodule
