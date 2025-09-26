// 4x8bit ROM
module ROM2(
    input  logic [1:0] addr,
    output logic [7:0] oneWord );
    
    parameter data  = 32'h00_C8_F9_AF; //left index
    parameter N_BITS  = 8; //no. of bits in rom word
    parameter N_WORDS = 4; //no. of words in rom
    parameter TOTAL   = N_BITS * N_WORDS - 1;
        
    //       Î»¿í                 ×Ö¿í
    logic [N_BITS-1 : 0] rom [0 : N_WORDS-1]; 

    integer i;   
    initial
        for(i=0; i<N_WORDS; i=i+1)
            rom[i] = data[(TOTAL - N_BITS * i) -: N_BITS];
//Èôi=1, Ôò rom[1] = data[( 31   - 8      * 1) -: 8]=data[23-:8]=data[23:16]

    assign oneWord = rom[addr];
endmodule