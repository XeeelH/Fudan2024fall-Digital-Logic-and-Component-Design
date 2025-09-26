// 4Î»Ë«ÏòÒÆÎ»¼Ä´æÆ÷
module ShiftReg2(
    input  logic CLK, Clear_b,  
    input  logic s1, s0,        // Select inputs
    input  logic MSB_in, LSB_in,// Serial inputs
    input  logic [3: 0] I_par,  // Parallel input
    output logic [3: 0] A_par); // Register output
    
    always_ff @ ( posedge CLK, negedge Clear_b)
        if (Clear_b == 0)   A_par <= 4'b0000;
        else 
            case ({s1, s0})
                2'b00: A_par <= A_par;                  // No change
                2'b01: A_par <= {MSB_in, A_par[3: 1]};  // Shift right
                2'b10: A_par <= {A_par[2: 0], LSB_in};  // Shift left
                2'b11: A_par <= I_par;                  // Parallel load
            endcase
endmodule