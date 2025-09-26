module Graycode_translator_2_Sim( );
    logic [3:0] Bin, Gray;
    B2G B2(.Bin(Bin), .Gray(Gray));
    
    initial
    begin
        #0  Bin = 4'b0000;
        #10 Bin = 4'b0001;
        #10 Bin = 4'b0010;
        #10 Bin = 4'b0011;
        #10 Bin = 4'b0100;
        #10 Bin = 4'b0101;
        #10 Bin = 4'b0110;
        #10 Bin = 4'b0111;
        #10 Bin = 4'b1000;
        #10 Bin = 4'b1001;
        #10 Bin = 4'b1010;
        #10 Bin = 4'b1011;
        #10 Bin = 4'b1100;
        #10 Bin = 4'b1101;
        #10 Bin = 4'b1110;
        #10 Bin = 4'b1111;
    end
endmodule 

