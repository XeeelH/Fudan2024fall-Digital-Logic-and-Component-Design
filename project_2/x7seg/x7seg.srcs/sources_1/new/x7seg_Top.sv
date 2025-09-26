module x7seg_Top(
    input  logic       CLK100MHZ,
    output logic [6:0] A2G,
    output logic [3:0] AN,
    output logic       DP );
    
    logic [15:0] x;
    assign x = 'h2024; //test value
    
    x7seg X7(.data(x),
             .clk (CLK100MHZ),
             .clr (0),
             .a2g (A2G),
             .an  (AN),
             .dp  (DP) );
             
endmodule
