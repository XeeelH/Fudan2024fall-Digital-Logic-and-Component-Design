module Leds(
    input  logic [3:0] SW,
    output logic [3:0] LED);
    
    assign LED = SW;
endmodule