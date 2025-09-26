// Ë«É«¾¯µÆ£ººìµÆÓëÀ¶µÆ
module rotatingLED( input logic clk,
                    input logic reset,
                   output logic RedLED1,
                   output logic BlueLED2 );  
    parameter  S0 = 0,  S1 = 1,  S2 = 2, S3 = 3, S4 = 4, S5 = 5,S6 = 6, S7 = 7;      
    logic [2:0]  state;  //ÈýÎ»¿íÂú×ã8ÖÖ×´Ì¬
        
    always_ff @(posedge clk)
        if (!reset) state <= S0;
        else case (state)
                 S0 : state <= S1;  
                 S1 : state <= S2;  
                 S2 : state <= S3; 
                 S3 : state <= S4;
                 S4 : state <= S5;
                 S5 : state <= S6;
                 S6 : state <= S7;  
             default: state <= S0;
             endcase      

    always_comb
        case (state)      
            S0 : begin RedLED1 = 1'b1; BlueLED2 = 1'b0; end // ºìÁÁ
            S1 : begin RedLED1 = 1'b0; BlueLED2 = 1'b1; end // À¶ÁÁ
            S2 : begin RedLED1 = 1'b1; BlueLED2 = 1'b0; end // ºìÁÁ 
            S3:  begin RedLED1 = 1'b0; BlueLED2 = 1'b0; end // À¶ÁÁ
            S4:  begin RedLED1 = 1'b1; BlueLED2 = 1'b1; end // ¶¼ÁÁ
            S5:  begin RedLED1 = 1'b0; BlueLED2 = 1'b0; end
            S6:  begin RedLED1 = 1'b1; BlueLED2 = 1'b1; end // ¶¼ÁÁ
            S7: begin RedLED1 = 1'b0; BlueLED2 = 1'b0; end
        endcase         
endmodule

