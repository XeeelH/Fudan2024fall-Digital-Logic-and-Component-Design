module Comp4task_Top(
    input  logic [7:0] SW,
    output logic [2:0] LED);
             
    Comp4task C4(.x(SW[7:4]),
                 .y(SW[3:0]),
                 .Great(LED[2]),
                 .Equal(LED[1]),
                 .Less(LED[0]) ); 
        
                              
//    CompN #(.N (4))
//          N4    (.x(SW[7:4]),
//                 .y(SW[3:0]),
//                 .Great(LED[2]),
//                 .Equal(LED[1]),
//                 .Less(LED[0]) );                              
endmodule