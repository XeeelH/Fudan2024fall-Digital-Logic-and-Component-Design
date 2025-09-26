module ALU4(
    input  logic       CLK100MHZ,
    input  logic [15:0] SW,  
    output logic [6:0] A2G,
    output logic       DP,
    output logic [7:0] AN,
    output logic [15:0] LED
     );  
   
    logic [1:0]  S;
    logic   M;
    logic   Cin;
    logic  Cout;
    logic [3:0] a;      
    logic [3:0] b;  
    logic [3:0] f;       
    logic [3:0] operator_symbol; // 加减号
    logic [2:0] alusel;  
    logic nf;            // 负数标志
    logic zf;            // 零标志    
    logic [1:0] DISPLAY;//用以标志需要何种数码管显示
    logic [4:0] temp;           
    logic [31:0] x ;
    
    assign a = SW[3:0];
    assign b = SW[7:4];
    assign Cin = SW[8];
    assign S = SW[14:13];
    assign M = SW[15];
    assign alusel = {M,S};
    assign x[3:0] = f;
    assign x[7:4] = Cout;
    assign x[11:8] = 5'b10000; //等号
    assign x[15:12] = Cin;
    assign x[19:16] = operator_symbol; 
    assign x[23:20] = b;
    assign x[27:24] = operator_symbol;  
    assign x[31:28] = a;
    assign LED = SW;
    
    always_comb
    begin
        Cout = 0;
        temp = 5'b00000;
        case(alusel)
            3'b100:         // a + b
                begin
                    temp = {1'b0, a} + {1'b0, b} + Cin;
                    f = temp[3:0];
                    Cout = temp[4];
                    operator_symbol = 5'b10001;
                    DISPLAY = 2'b01; // 数码管都需有显示
                end
            3'b101:         // a - b
                begin
                    temp = {1'b0, a} - {1'b0, b} - Cin;
                    f = temp[3:0];
                    Cout = temp[4];
                    operator_symbol = 5'b10010;
                    DISPLAY = 2'b01;
                end
            3'b000: 
                begin
                    f = ~a;   // NOT a
                    DISPLAY = 2'b00; //数码管只需三个有显示
                end
            3'b001: 
                begin
                    f = a & b;// a AND b
                    DISPLAY = 2'b10; //数码管只需四个有显示
                end
            3'b010: 
                begin
                    f = a | b;// a OR b
                    DISPLAY = 2'b10;
                end
            3'b011: 
                begin
                    f = a ^ b;// a XOR b
                    DISPLAY = 2'b10;
                end
            default: 
                begin
                    f = a;
                    DISPLAY = 2'b00;
                end
        endcase
        nf = f[3];
        if(f==4'b0000) zf = 1;
        else           zf = 0;
    end
    
    x7seg X7(.data(x),
             .clk (CLK100MHZ),
             .display(DISPLAY),
             .a2g (A2G),
             .an  (AN),
             .dp  (DP) );
endmodule