// 4位带并行预置的计数器: 行为描述
module Counter4(
    input  logic CLK,       
    input  logic Clear_n,   
    input  logic Load,     
    input  logic Count,    
    input  logic [3: 0] Data_in,          
    output logic [3: 0] A_count, 
    output logic        C_out  );  
                                 
    assign C_out = Count & (~Load) & (A_count == 4'b1111);
    
    always_ff @ ( posedge CLK, negedge Clear_n)
        if      (~Clear_n) A_count <= 4'b0000; //clear优先级最高
        else if (Load)     A_count <= Data_in; // 并行预置
        else if (Count)    A_count <= A_count + 1'b1;
        else               A_count <= A_count;      
endmodule