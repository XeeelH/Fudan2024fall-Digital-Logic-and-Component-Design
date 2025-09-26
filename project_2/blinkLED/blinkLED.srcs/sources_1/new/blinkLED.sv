module blinkLED(
    input logic CLK100MHZ,
    output logic [1:0] LED   );
    
    logic [30:0] blinkCount;
    
    always @(posedge CLK100MHZ) 
	   blinkCount <= blinkCount + 1;
   
    assign LED[0] = blinkCount[25]; //Slow
    assign LED[1] = blinkCount[24]; //Fast
endmodule