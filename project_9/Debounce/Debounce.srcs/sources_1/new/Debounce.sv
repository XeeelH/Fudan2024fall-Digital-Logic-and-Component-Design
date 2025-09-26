// N个按钮开关的抖动消除电路
module Debounce  #(parameter N = 1)
    ( input  logic clk, clr,
      input  logic [N-1:0] inp,
      output logic [N-1:0] outp );
      
    logic [N-1:0] delay1, delay2, delay3;
    
    always_ff @(posedge clk, posedge clr)
    begin
        if(clr) begin
            delay1 <= 0;
            delay2 <= 0;
            delay3 <= 0;        end
        else begin
            delay1 <= inp;
            delay2 <= delay1;
            delay3 <= delay2;   end
    end
    
    assign outp = delay1 & delay2 & delay3;
endmodule