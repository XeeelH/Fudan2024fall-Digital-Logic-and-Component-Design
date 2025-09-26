module Button(
    input  logic      BTNC,
    output logic [0:0] LED);
    
    assign LED[0] = BTNC;
endmodule