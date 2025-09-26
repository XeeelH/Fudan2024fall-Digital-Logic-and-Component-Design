`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/01/01 15:55:03
// Design Name: 
// Module Name: controller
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


module controller(
    input  logic [5:0] op, funct,
    input  logic       zero,
    output logic       memtoreg, memwrite,
    output logic       pcsrc, alusrc,
    output logic       regdst, regwrite,
    output logic       jump,
    output logic       immext,
    output logic [2:0] alucontrol
    );
    
    logic [2:0] aluop;
    logic branch_beq, branch_bne;
    
    maindec md(
        .op(op),
        .memtoreg(memtoreg), 
        .memwrite(memwrite),
        .branch_beq(branch_beq), 
        .branch_bne(branch_bne),
        .alusrc(alusrc),
        .regdst(regdst),
        .regwrite(regwrite),
        .jump(jump),
        .immext(immext),
        .aluop(aluop)
    );
    
    aludec ad(
        .funct(funct),
        .aluop(aluop),
        .alucontrol(alucontrol)
    );
    
    assign pcsrc = (branch_beq & zero) | (branch_bne & ~zero);
    
endmodule
