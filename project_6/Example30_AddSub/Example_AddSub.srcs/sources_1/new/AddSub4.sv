// 四位加/减法器：逻辑方程
module AddSub4(
    input  logic [3:0] a,  // input wire [3:0] a,
    input  logic [3:0] b,  // input wire [3:0] b,
    input  logic       m,  // input wire m,
    output logic [3:0] s,  // output wire [3:0] s,
    output logic cf,       // output wire cf,
    output logic ovf );    // output wire ovf );
    
    logic [4:0] c;   // wire [4:0] c;
    logic [3:0] bx;  // wire [3:0] bx;
    
    assign bx = b ^ {4{m}};
    assign c[0] = m;    // m=0全加器，m=1全减器
    assign s = a ^ bx ^ c[3:0];
    assign c[4:1] = a & bx | c[3:0] & (a ^ bx);
    assign cf = c[4];
    assign ovf = c[3] ^ c[4];
endmodule