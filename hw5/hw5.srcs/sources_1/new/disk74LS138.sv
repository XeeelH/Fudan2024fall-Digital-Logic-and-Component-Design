module disk74LS138(
    input logic [2:0] A,    //select inputs
    input logic S1, S2, S3, //enable inputs
    output logic [7:0] Y
    );
    
    always_comb
        begin
            if(S1 == 0 || (S2|S3)==1)
                Y = 8'b11111111;
            else 
                case(A)
                3'b000: Y = 8'b11111110;
                3'b001: Y = 8'b11111101;
                3'b010: Y = 8'b11111011;
                3'b011: Y = 8'b11110111;
                3'b100: Y = 8'b11101111;
                3'b101: Y = 8'b11011111;
                3'b110: Y = 8'b10111111;
                3'b111: Y = 8'b01111111;
                default: Y = 8'bzzzzzzzz;
                endcase
            end
    
endmodule
