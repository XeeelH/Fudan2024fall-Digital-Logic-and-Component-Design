module colorLED(
   input  logic [2:0] SW,
   output logic LED16_B,
   output logic LED16_G,
   output logic LED16_R);
   
   assign LED16_B = SW[0];
   assign LED16_G = SW[1];
   assign LED16_R = SW[2];
endmodule