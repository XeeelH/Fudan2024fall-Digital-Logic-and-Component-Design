module Gray(
    input  logic [3:0] Bin,
    output logic [3:0] Gray );
    
    assign Gray[3] = Bin[3]; 
    assign Gray[2] = Bin[3] ^ Bin[2];
    assign Gray[1] = Bin[2] ^ Bin[1];
//  assign Gray[0] = Bin[1] ^ Bin[0];

    // ´íÎóÐ´·¨:
    assign Gray[0] = Bin[1] * Bin[0]; // * 
endmodule