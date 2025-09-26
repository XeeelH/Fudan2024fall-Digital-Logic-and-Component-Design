`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/12 11:35:09
// Design Name: 
// Module Name: Adder_74LS283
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
module Adder_74LS283(
    input  logic [3:0] a,
    input  logic [3:0] b,
    input  logic       c0,
    output logic [3:0] s,
    output logic       c4
    );
   
   logic [2:0] c;
   
   assign c[0] = (a[0]&b[0])|(~a[0]&b[0]|a[0]&~b[0])&c0;
   assign c[1] = (a[1]&b[1])|(~a[1]&b[1]|a[1]&~b[1])&c[0];
   assign c[2] = (a[2]&b[2])|(~a[2]&b[2]|a[2]&~b[2])&c[1];
   assign c4 = (a[3]&b[3])|(~a[3]&b[3]|a[3]&~b[3])&c[2];
   assign s[0] = (~a[0]&b[0]|a[0]&~b[0])&~c0|~(~a[0]&b[0]|a[0]&~b[0])&c0;
   assign s[1] = (~a[1]&b[1]|a[1]&~b[1])&~c[0]|~(~a[1]&b[1]|a[1]&~b[1])&c[0];
   assign s[2] = (~a[2]&b[2]|a[2]&~b[2])&~c[1]|~(~a[2]&b[2]|a[2]&~b[2])&c[1];
   assign s[3] = (~a[3]&b[3]|a[3]&~b[3])&~c[2]|~(~a[3]&b[3]|a[3]&~b[3])&c[2];
    
endmodule
