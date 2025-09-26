module Traffic_Top(
    input  logic CLK100MHZ,
    input  logic BTNC,
    output logic [5:0]LED );
    
    logic clk3Hz;
    
    clkdiv  U1(.clk(CLK100MHZ), .clr(BTNC), .clk3(clk3Hz));
    Traffic U2(.clk3(clk3Hz), .clr(BTNC), .lights(LED));
endmodule