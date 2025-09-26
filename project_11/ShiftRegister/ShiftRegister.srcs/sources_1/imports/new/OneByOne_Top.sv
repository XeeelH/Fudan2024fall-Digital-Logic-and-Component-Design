module OneByOne_Top(
    input logic CLK100MHZ,
    input logic BTNC,
    output logic [15:0] LED   );
    
    logic clk3Hz;
    
    Clk3Hz C3(CLK100MHZ, clk3Hz);
    
    OneByOne O1( .clk(clk3Hz),
                 .reset(!BTNC),
                 .led(LED) );
endmodule