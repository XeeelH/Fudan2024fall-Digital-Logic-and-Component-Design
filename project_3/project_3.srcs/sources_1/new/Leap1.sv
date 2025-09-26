module Leap1(
    input  logic [15:0] data,
    output logic        led16_g,
    output logic        led16_r );
    
    logic [3:0] y;
    
    always_comb
    if(data[7:0]!=8'b0000000)
        begin
            if(data[4]==0)
                begin
                    if(data[3:0]==4'b0000||data[3:0]==4'b0100||data[3:0]==4'b1000)
                        begin
                            led16_g = 1;//ÂÌµÆÁÁ
                            led16_r = 0;
                        end
                    else 
                        begin
                            led16_g = 0;
                            led16_r = 1;
                        end
                end
            else if(data[4]==1)
                begin
                    if(data[3:0]==4'b0010||data[3:0]==4'b0110)
                        begin
                            led16_g = 1;
                            led16_r = 0;
                        end
                    else 
                        begin
                            led16_g = 0;
                            led16_r = 1;
                        end
                end
            else 
                begin
                    led16_g = 0;
                    led16_r = 1;
                end
        end
    else
        begin
            if(data[12]==0)
                begin
                    if(data[11:8]==4'b0000||data[11:8]==4'b0100||data[11:8]==4'b1000)
                        begin
                            led16_g = 1;
                            led16_r = 0;
                        end
                    else 
                        begin
                            led16_g = 0;
                            led16_r = 1;
                        end
                end
            else if(data[4]==1)
                begin
                    if(data[11:8]==4'b0010||data[11:8]==4'b0110)
                        begin
                            led16_g = 1;
                            led16_r = 0;
                        end
                    else 
                        begin
                            led16_g = 0;
                            led16_r = 1;
                        end
                end
            else 
                begin
                    led16_g = 0;
                    led16_r = 1;
                end
        end
    
    
endmodule 