module transformer_Top(
    input  logic CLK100MHZ,
    input  logic [15:0] SW,
    output logic [6:0] A2G,
    output logic [7:0] AN,
    output logic       DP   );
    
    logic [15:0] x;
    logic [15:0] after_trans;
    logic [31:0] out;
    integer n;
    logic [3:0] Bin;    //Bin[2:0]¶ÔÓ¦A[2:0]
    logic [3:0] Gray;
    logic [7:0] Y1;
    logic [7:0] Y2;
    
    always_comb
        begin 
        x[15:0] = SW[15:0];
        if(x[15:12] >= 4'ha)     x[15:12] = 0;
        if(x[11:8] >= 4'ha)      x[11:8] = 0;
        if(x[7:4] >= 4'ha)       x[7:4] = 0;
        if(x[3:0] >= 4'ha)       x[3:0] = 0;  
        end
    
    disk74LS138(.A(Bin[2:0]),
                .S1(0),
                .S2(Bin[3]),
                .S3(0),
                .Y(Y1));
    disk74LS138(.A(Bin[2:0]),
                .S1(Bin[3]),
                .S2(0),
                .S3(0),
                .Y(Y2));
                
    Gray1(  .Y1(Y1),
            .Y2(Y2),
            .Gray(Gray));
      
module Gray1(
    input logic Y1[7:0],
    input logic Y2[7:0],
    output logic Gray[3:0]);
    

    assign Gray[0] = ~(Y2[1] & Y2[2] & Y2[5] & Y2[6] & Y1[1] & Y1[2] & Y1[5] & Y1[6]);
    assign Gray[1] = ~(Y2[2] & Y2[3] & Y2[4] & Y2[5] & Y1[2] & Y1[3] & Y1[4] & Y1[5]);
    assign Gray[2] = ~(Y2[1] & Y2[2] & Y2[3] & Y2[0] & Y1[4] & Y1[5] & Y1[6] & Y1[7]);
    assign Gray[3] = Bin[3];
    
endmodule

    
    assign out = {x, Gray};
    
    x7Seg X7(.x(out),
             .clk(CLK100MHZ),
             .clr(0),
             .SW(SW),
             .a2g(A2G),
             .an(AN),
             .dp(DP));
    
endmodule
