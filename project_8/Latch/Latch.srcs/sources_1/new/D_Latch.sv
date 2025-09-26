// DËø´æÆ÷
module D_Latch(
    input  logic enable, 
    input  logic D,      
    output logic Q );  // output reg Q);
    
    always_latch
    // always @(enable, D)
        if(enable) Q <= D;
        //µÈÍ¬ÓÚif(enable ==1)
endmodule