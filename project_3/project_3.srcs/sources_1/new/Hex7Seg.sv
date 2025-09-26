module Hex7Seg(input  logic [3:0] digit,
               output  logic [6:0] a2g );
               
    always_comb
        case(digit)
            'd0: a2g = 7'b0000001; 
            'd1: a2g = 7'b1001111; 
            'd2: a2g = 7'b0010010; 
            'd3: a2g = 7'b0000110; 
            'd4: a2g = 7'b1001100; 
            'd5: a2g = 7'b0100100; 
            'd6: a2g = 7'b0100000; 
            'd7: a2g = 7'b0001111; 
            'd8: a2g = 7'b0000000; 
            'd9: a2g = 7'b0000100; 
        default: a2g = 7'b1111111;
        endcase
endmodule

