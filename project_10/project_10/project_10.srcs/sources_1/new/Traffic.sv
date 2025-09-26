`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/04 11:12:33
// Design Name: 
// Module Name: Traffic
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Traffic(
    input  logic onesecond,
    input  logic clr,
    output logic lightNS_G,
    output logic lightNS_R,
    output logic lightEW_G,
    output logic lightEW_R
    );
    
    logic [1:0] state;  //reg£¬×´Ì¬
    logic [1:0] count;  //reg£¬ÑÓ³Ù¼ÆÊý
    logic [1:0] lightNS,lightEW;
    
    assign lightNS = {lightNS_G,lightNS_R};
    assign lightEW = {lightEW_G,lightEW_R};
    
    parameter  S0=2'b00, S1=2'b01, S2=2'b10, S3=2'b11;
    parameter  Sec15=2'b01, //1Ãë
                Sec45=2'b11; //3Ãë
    
    always_ff @(posedge onesecond, posedge clr)
    begin
        if(clr==1)                  begin  state<=S0; count<=0;        end            
        else
            case(state)
                S0: if(count<Sec45)  begin  state<=S0; count<=count+1;  end                        
                    else             begin  state<=S1; count<=0;        end                         
                S1: if(count<Sec15)  begin  state<=S1; count<=count+1;  end                        
                    else             begin  state<=S2; count<=0;        end                        
                S2: if(count<Sec45)  begin  state<=S2; count<=count+1;  end                       
                    else             begin  state<=S3; count<=0;        end
                S3: if(count<Sec15)  begin  state<=S3; count<=count+1;  end                        
                    else             begin  state<=S0; count<=0;        end                         
                default              begin  state<=S0; count<=0;        end                         
             endcase               
    end
    // Êä³öÂß¼­
    always_comb    //¿ØÖÆ²»Í¬×´Ì¬ÏÂµÄºìÂÌµÆ
    begin                    
        case(state)          
            S0: begin lightNS = 2'b10; lightEW = 2'b01; end //ÂÌ ºì
            S1: begin lightNS = 2'b11; lightEW = 2'b01; end //»Æ ºì
            S2: begin lightNS = 2'b01; lightEW = 2'b10; end //ºì ÂÌ 
            S3: begin lightNS = 2'b01; lightEW = 2'b11; end //ºì »Æ
            default  begin lightNS = 2'b01; lightEW = 2'b01; end
        endcase
    end             
    
endmodule
