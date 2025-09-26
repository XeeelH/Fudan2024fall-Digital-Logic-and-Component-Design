module singlePort_RAM_synRead  
    #( parameter ADDR_WIDTH = 12, DATA_WIDTH = 8 )
     (input  logic clk,
      input  logic we,     // Write enable
      input  logic [ADDR_WIDTH-1 : 0] addr, 
      input  logic [DATA_WIDTH-1 : 0] din,
      output logic [DATA_WIDTH-1 : 0] dout ); 
    
    //       位宽                    字宽  
    logic [DATA_WIDTH-1: 0] RAM [2**ADDR_WIDTH-1 : 0];
    logic [ADDR_WIDTH-1: 0] addr_reg ;

    always_ff @(posedge clk)
    begin   //=== 先写后读 ===
        if (we) RAM[addr] <= din;  // write operation
        addr_reg <= addr;          //同步地址
    end

    assign   dout = RAM[addr_reg]; // read operation 同步 
endmodule