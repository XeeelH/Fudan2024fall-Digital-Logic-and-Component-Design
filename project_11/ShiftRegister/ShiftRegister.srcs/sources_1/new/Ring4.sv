// 4Î»»·ÐÎ¼Ä´æÆ÷
module Ring4(
    input  logic clk,
    input  logic clr,
    output logic [3:0] q ); 
    
    always_ff @(posedge clk, posedge clr)
    begin
        if(clr == 1)  
            q <= 4'b0001;
        else
        begin
            q[3]   <= q[0];
            q[2:0] <= q[3:1];
        end
    end
endmodule