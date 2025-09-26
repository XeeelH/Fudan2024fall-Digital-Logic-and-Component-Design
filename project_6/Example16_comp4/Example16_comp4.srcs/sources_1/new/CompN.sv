module CompN
    #(parameter N = 4)
    ( input  logic [N-1:0] x,
      input  logic [N-1:0] y,
      output logic Great,
      output logic Equal,
      output logic Less   );
    
    always_comb
    begin
        Great = 0;
        Equal = 0;
        Less  = 0;
        if(x >  y) Great = 1;
        if(x == y) Equal = 1;
        if(x <  y) Less  = 1;
    end
endmodule