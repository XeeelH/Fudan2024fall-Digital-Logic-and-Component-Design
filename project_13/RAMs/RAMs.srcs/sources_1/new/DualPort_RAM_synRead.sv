module DualPort_RAM_synRead
    #(parameter ADDR_WIDTH = 6, DATA_WIDTH = 8 )
    ( input  logic clk,
      input  logic we,   // Write enable
      input  logic [ADDR_WIDTH-1: 0] addr_a, addr_b,
      input  logic [DATA_WIDTH-1: 0] din_a,
      output logic [DATA_WIDTH-1: 0] dout_a, dout_b);
    
    //        Î»¿í                  ×Ö¿í     
    logic [DATA_WIDTH-1: 0] RAM [2**ADDR_WIDTH-1: 0];
    logic [ADDR_WIDTH-1: 0] addr_a_reg, addr_b_reg;
    
    always_ff @(posedge clk)
    begin
        if (we) RAM[addr_a] <= din_a; // write operation
        addr_a_reg <= addr_a;
        addr_b_reg <= addr_b;     
    end            
    
    assign dout_a = RAM[addr_a_reg];  // read operations 1
    assign dout_b = RAM[addr_b_reg];  // read operations 2
endmodule