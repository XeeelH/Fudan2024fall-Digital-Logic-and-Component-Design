module singlePort_RAM_asynRead
    #( parameter ADDR_WIDTH = 12, DATA_WIDTH = 8 )
     (input  logic clk,
      input  logic we,      // Write enable
      input  logic [ADDR_WIDTH-1 : 0] addr, 
      input  logic [DATA_WIDTH-1 : 0] din,
      output logic [DATA_WIDTH-1 : 0] dout ); 

    //       Î»¿í                    ×Ö¿í
    logic [DATA_WIDTH-1 : 0] RAM [2**ADDR_WIDTH-1 : 0];
    
    always_ff @(posedge clk)
        if (we) RAM[addr] <= din;  // write operation        
    
    assign      dout = RAM[addr];  // read operation Òì²½
endmodule