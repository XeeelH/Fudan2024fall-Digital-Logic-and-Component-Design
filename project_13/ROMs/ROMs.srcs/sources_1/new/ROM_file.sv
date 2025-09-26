// ROM: 64x32bit
module iMemory(input  logic [5:0]  addr ,
               output logic [31:0] data );  
               
    //     Î»¿í      ×Ö¿í
    logic [31:0] ROM [63:0];
    
    initial 
        $readmemh("Test.dat", ROM);
    
    assign data = ROM[addr];
endmodule