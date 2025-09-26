// 用两个或非门首尾相连
module RS_latch(
    input  logic R,
    input  logic S,
    output logic Q);  

    logic Qnot;
    
    nor n1(Q   , R, Qnot);
    nor n2(Qnot, S, Q);
endmodule