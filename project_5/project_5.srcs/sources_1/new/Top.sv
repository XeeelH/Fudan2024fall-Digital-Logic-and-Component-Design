module Top(
    input  logic CLK100MHZ,
    input  logic [15:12] SW,
    output logic [6:0] A2G,
    output logic [7:0] AN,
    output logic [15:12] LED,
    output logic       DP);
    
    logic [31:0] out;
    logic [3:0] Bin;
    logic [31:0] x;
    logic [3:0] Gray;
    logic [7:0] Y1;
    logic [7:0] Y2;

    assign Bin[3:0] = SW[15:12];
    assign LED = SW;
    
    
    disk74LS138 disk1(
        .A(Bin[2:0]),
        .S1(1), //S1接的是高电平！
        .S2(Bin[3]),
        .S3(0),
        .Y(Y1));
        
    disk74LS138 disk2(
        .A(Bin[2:0]),
        .S1(Bin[3]),
        .S2(0),
        .S3(0),
        .Y(Y2));
        
    Gray1 gray(
        .onebit(SW[15]),
        .Y1(Y1),
        .Y2(Y2),
        .Gray(Gray));
    
    assign out = {{3'b0,{Bin[3]}}, {3'b0,{Bin[2]}}, {3'b0,{Bin[1]}}, {3'b0,{Bin[0]}}, {3'b0,{Gray[3]}}, {3'b0,{Gray[2]}}, {3'b0,{Gray[1]}}, {3'b0,{Gray[0]}} };
    
    x7Seg X7(.x(out),
             .clk(CLK100MHZ),
             .clr(0),
             .a2g(A2G),
             .an(AN),
             .dp(DP));

endmodule
