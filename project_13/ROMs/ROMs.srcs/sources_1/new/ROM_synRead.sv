module ROM_synRead( input  logic clk, 
                    input  logic [2:0] addr,
                    output logic [7:0] data );
    logic [2:0] addr_reg;
    always_ff @(posedge clk)
        addr_reg <= addr;  
        
    always_comb                       // image ROM 
        case (addr_reg) 
            3'h0: data = 8'b0011_1100; //   **** 
            3'h1: data = 8'b0111_1110; //  ****** 
            3'h2: data = 8'b1111_1111; // ******** 
            3'h3: data = 8'b1111_1111; // ******** 
            3'h4: data = 8'b1111_1111; // ******** 
            3'h5: data = 8'b1111_1111; // ******** 
            3'h6: data = 8'b0111_1110; //  ****** 
            3'h7: data = 8'b0011_1100; //   **** 
        endcase

    logic rom_bit;             // ROM中每个像素值    
    assign rom_bit  = data[3]; // ROM addr行中第3列值                       
endmodule