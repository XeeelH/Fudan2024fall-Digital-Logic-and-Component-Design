// 
module _74LS163set0(
    input  logic Clk, Clr,
    output logic [3:0] Q  );        
    
    logic Clr_n;     
    assign Clr_n = ~(Q[0] & Q[3]) & Clr;     
    
    _74LS163 U1(Clk,
                Clr_n,
                1,
                1, 1,
                0, 0, 0, 0,
                Q[3], Q[2], Q[1], Q[0]  );
endmodule