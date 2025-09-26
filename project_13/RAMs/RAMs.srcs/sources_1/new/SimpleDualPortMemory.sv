// read 和 write是并行的
module SimpleDualPortRAM1(
    input logic         clk, wr_en,
    input logic  [ 9:0] rd_adr, 
    input logic  [ 9:0] wr_adr,
    input logic  [15:0] data_in,
    output logic [15:0] data_out );
    
    //     位宽        字宽
    logic [15:0] RAM [1023:0];
    
    always_ff @( posedge clk )
    begin
        data_out <= RAM[rd_adr];            //Read  RAM
        if (wr_en)  RAM[wr_adr] <= data_in; //Write RAM         
    end
endmodule

// read 和 write是并行的
module SimpleDualPortRAM2(
    input logic         clk, wr_en,
    input logic  [ 9:0] rd_adr, wr_adr,
    input logic  [15:0] data_in,
    output logic [15:0] data_out );
    
    //     位宽        字宽    
    logic [15:0] RAM [1023:0];
    
    always_ff @( posedge clk )
    begin
        if (wr_en)  RAM[wr_adr] <= data_in; //write RAM
        data_out <= RAM[rd_adr];            //Read RAM   
    end
endmodule