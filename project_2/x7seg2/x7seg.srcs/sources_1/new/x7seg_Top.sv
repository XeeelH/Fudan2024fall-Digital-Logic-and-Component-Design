module x7seg_Top(
    input  logic       CLK100MHZ,
    input  logic [15:0] SW,
    output logic [6:0] A2G,
    output logic [7:0] AN,
    output logic       DP );
    
    logic [31:0] x;//用于接收8个数码管各自显示的数据，数据有16个，故每个数码管需要四位宽信号来存储需显示数据，因此x需要有32位宽
    assign x[31:16] = 'h0480; //test value
    assign x[15:0] = SW [15:0];
    x7seg X7(.data(x), //x一部分信号由设定的value值决定，一部分由sw的信号决定
             .clk (CLK100MHZ),
             .clr (0),
             .a2g (A2G),
             .an  (AN),
             .dp  (DP) );
endmodule

