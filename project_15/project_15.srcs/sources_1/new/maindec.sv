`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/01/01 15:55:03
// Design Name: 
// Module Name: maindec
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


module maindec(
    input  logic [5:0] op,
    output logic       memtoreg, memwrite,
    output logic       branch_beq, branch_bne,
    output  logic      alusrc,
    output logic       regdst,regwrite,
    output logic       jump,
    output logic       immext,
    output logic [2:0] aluop
    );
    
    logic [11:0] controls;
    assign {regwrite, regdst, alusrc, branch_beq, branch_bne, memwrite, memtoreg, jump, aluop, immext} = controls;
    
    always_comb
        case(op)
            6'b000000: controls <= 12'b110000000100; // RTYPE
            6'b100011: controls <= 12'b101000100000; // LW
            6'b101011: controls <= 12'b001001000000; // SW
            6'b000100: controls <= 12'b000100000010; // BEQ
            6'b001000: controls <= 12'b101000000000; // ADDI
            6'b000010: controls <= 12'b000000010000; // J
            6'b000101: controls <= 12'b000010000010; // BNE
            6'b001101: controls <= 12'b101000000111; // ORI
            6'b001100: controls <= 12'b101000001001; // ANDI
            default:   controls <= 12'bxxxxxxxxxxxx; // illegal op
        endcase
    
endmodule
