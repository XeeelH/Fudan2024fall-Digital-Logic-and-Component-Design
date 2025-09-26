// 100MHz时钟产生1秒输出
module OneSecond(
    input  logic clk,
    output logic OneSecond );
    
    parameter N = 99_999999; // =100M-1
    logic [31:0] count;
    
    always @(posedge clk)
    begin
        OneSecond <= 0;
        if(count < N) count <= count + 1;
        else
        begin
            count     <= 0;
            OneSecond <= 1;
        end
    end
endmodule