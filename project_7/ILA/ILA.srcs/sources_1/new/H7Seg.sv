module h7seg(input   logic       x,
             output  logic [6:0] a2g ); 
    
    // a2g format {a, b, c, d, e, f, g} 
    always_comb
        case (x) 
            'h0: a2g = 7'b0000001; 
            'h1: a2g = 7'b1001111; 
        endcase 
endmodule