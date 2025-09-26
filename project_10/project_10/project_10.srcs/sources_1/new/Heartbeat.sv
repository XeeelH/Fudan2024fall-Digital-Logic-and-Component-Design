`timescale 1ns / 1ps

module Heartbeat(
    input  logic OneSecond,
    input  logic clk,
    input  logic clr,
    output logic [7:0] an,
    output logic [6:0] a2g
    );
    
    logic [1:0] state;  //reg£¬×´Ì¬
    logic count;  //reg£¬ÑÓ³Ù¼ÆÊý
    logic [7:0] beat;
    
    parameter  S0=2'b00, S1=2'b01, S2=2'b10, S3=2'b11;
    
    always_ff @(posedge OneSecond, posedge clr)
    begin
        if(clr==1)               begin  state<=S0; count<=0;        end            
        else
            case(state)
                S0: if(count<1)  begin  state<=S0; count<=count+1;  end                        
                    else         begin  state<=S1; count<=0;        end                         
                S1: if(count<1)  begin  state<=S1; count<=count+1;  end                        
                    else         begin  state<=S2; count<=0;        end                        
                S2: if(count<1)  begin  state<=S2; count<=count+1;  end                       
                    else         begin  state<=S3; count<=0;        end 
                S3: if(count<1)  begin  state<=S3; count<=count+1;  end                       
                    else         begin  state<=S0; count<=0;        end                     
                default          begin  state<=S0; count<=0;        end                         
             endcase               
    end
    
    always_comb    
    begin                    
        case(state)          
            S0:      beat = 8'b00011000; 
            S1:      beat = 8'b00100100; 
            S2:      beat = 8'b10000001;
            S3:      beat = 8'b00100100; 
            default  beat = 8'b00011000; 
        endcase
    end     
    
    x7Seg x1(
        .state(beat),
        .clk(clk),
        .a2g(a2g),
        .an(an)
    );
    
endmodule
