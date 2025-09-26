module led(
    input  logic [15:0] SW,
    output logic [15:0] LED );
    
    assign LED = SW;
    assign LED[8] = LED[15]&&SW[8];
endmodule