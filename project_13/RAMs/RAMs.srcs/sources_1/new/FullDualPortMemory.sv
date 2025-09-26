module FullDualPortMemory(
    input logic        clk_a, clk_b,
    input logic        wr_a,  wr_b,
    input logic [ 9:0] address_a, address_b,
    input logic [15:0] data_in_a, data_in_b,    
    output logic[15:0] dat_out_a, dat_out_b );
    
    logic [15:0] RAM [1023:0];
    
    // Port a
    always_ff @( posedge clk_a )
    begin
        dat_out_a          <= RAM[address_a];
        if (wr_a)   
        begin
            dat_out_a      <= data_in_a;
            RAM[address_a] <= data_in_a;
        end
    end

    // Port b
    always_ff @( posedge clk_b )
    begin
        dat_out_b          <= RAM[address_b];
        if (wr_b)    
        begin
            dat_out_b      <= data_in_b;
            RAM[address_b] <= data_in_b;
        end
    end    
endmodule