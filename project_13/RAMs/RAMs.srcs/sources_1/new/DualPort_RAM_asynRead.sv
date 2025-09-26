module DualPort_RAM_asynRead
    #(parameter ADDR_WIDTH = 6, DATA_WIDTH = 8 )
    ( input  logic clk,
      input  logic we,  // Write enable
      input  logic [ADDR_WIDTH-1: 0] addr_a, addr_b ,
      input  logic [DATA_WIDTH-1: 0] din_a,
      output logic [DATA_WIDTH-1: 0] dout_a, dout_b );
   
    //        Î»¿í                  ×Ö¿í   
    logic [DATA_WIDTH-1: 0] RAM [2**ADDR_WIDTH-1: 0];
    
    always_ff @(posedge clk)
        if (we) RAM[addr_a] <= din_a; // write operation
            
    assign dout_a = RAM[addr_a];    // read operations 1
    assign dout_b = RAM[addr_b];    // read operations 2
endmodule