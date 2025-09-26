module CouterTop(
    input  logic       CLK100MHZ,
    output logic [0:0] LED);
    
    logic clk_1Hz;
    OneSecond _1s(CLK100MHZ, clk_1Hz);
    
    Flip F1(clk_1Hz, LED);
endmodule