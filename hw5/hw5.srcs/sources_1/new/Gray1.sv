module Gray1(
    input logic onebit,
    input logic [7:0] Y1,
    input logic [7:0] Y2,
    output logic [3:0] Gray);
    

    assign Gray[0] = ~(Y2[1] & Y2[2] & Y2[5] & Y2[6] & Y1[1] & Y1[2] & Y1[5] & Y1[6]);
    assign Gray[1] = ~(Y2[2] & Y2[3] & Y2[4] & Y2[5] & Y1[2] & Y1[3] & Y1[4] & Y1[5]);
    assign Gray[2] = ~(Y2[1] & Y2[2] & Y2[3] & Y2[0] & Y1[4] & Y1[5] & Y1[6] & Y1[7]);
    assign Gray[3] = onebit;
    
endmodule