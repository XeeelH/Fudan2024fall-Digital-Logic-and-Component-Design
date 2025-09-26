module Gray_Top(
    input  logic         CLK100MHZ,
    input  logic [15:12] SW,
    output logic [15:12] LED,
    output logic [6:0]   A2G,
    output logic [7:0]   AN    );
    
    assign LED = SW;
    
    logic [3:0] GrayData;
    Gray G1(SW, GrayData);
    
    ila_G iG1(.clk   (CLK100MHZ),
              .probe0(SW[15:12]),
              .probe1(GrayData ) );        
    
    x7seg x7(CLK100MHZ,
             {SW, GrayData},
             A2G,
             AN  ); 
endmodule