module WaterLED( input logic clk, reset,
                output logic [15:0] led );  
    parameter  S0 = 0,  S1 = 1,  S2 = 2, S3 = 3,  S4 = 4,
                S5 = 5,  S6 = 6,  S7 = 7, S8 = 8;             
    logic [3:0]  state;  
        
    always_ff @(posedge clk)
        if (!reset) state <= S0;
        else case (state)
                S0: state <= S1;  S1: state <= S2;  S2: state <= S3;
                S3: state <= S4;  S4: state <= S5;  S5: state <= S6;
                S6: state <= S7;  S7: state <= S8;  S8: state <= S0;
                default: state <= S0;
             endcase      

    always_comb
        case (state)      // 从两边往中间逐个亮
            S0 : led = 16'b0000_0000_0000_0000;  
            S1 : led = 16'b1000_0000_0000_0001;  
            S2 : led = 16'b1100_0000_0000_0011; 
            S3 : led = 16'b1110_0000_0000_0111; 
            S4 : led = 16'b1111_0000_0000_1111; 
            S5 : led = 16'b1111_1000_0001_1111; 
            S6 : led = 16'b1111_1100_0011_1111; 
            S7 : led = 16'b1111_1110_0111_1111; 
            S8 : led = 16'b1111_1111_1111_1111; 
        default: led = 16'b0000_0000_0000_0000;  //全灭
        endcase         
endmodule