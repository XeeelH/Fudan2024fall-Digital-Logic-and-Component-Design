module stopwatch( input  logic clk, reset, pause,
        output logic [3:0] msh, msl, sh, sl, minh, minl); 
        //                  百分秒、 秒、 分的高位和低位
    
    logic cout1;    // 百分秒向秒的进位
    logic cout2;    // 秒向分的进位

    // 分：每满60，自动从0开始计数
    always_ff @(posedge cout2, posedge reset)
    begin
        if(reset)  {minh, minl} <= 8'h00; //reset
        else if(minl==9)           // _9
        begin
            minl <= 0;             // _0
            if(minh==5) minh <= 0; // 59
            else minh <= minh + 1; // 10
        end
        else                       // _1
            minl <= minl + 1;      
    end
    
    // 秒：每满60，cout2向分产生一个进位
    always_ff @(posedge cout1, posedge reset)
    begin
        if(reset)                  // reset
        begin
            cout2 <= 0;  {sh, sl} <= 8'h00; 
        end
        else if(sl==9)             // _9
        begin
            sl <= 0;               // _0
            if(sh==5)              // 59
            begin
                cout2 <= 1; sh <= 0;//00
            end
            else       sh <= sh + 1;//10
        end
        else                       // _1
        begin
            cout2 <= 0; sl <= sl + 1;
        end
    end
        
    //百分秒：每满100，cout1向秒产生一个进位
    always_ff @(posedge clk, posedge reset)
    begin
        if(reset)
        begin
            cout1 <= 0;    {msh, msl} <= 8'h00;       
        end
        else if(!pause) //高电平暂停计时，低电平正常计时
        begin
            if(msl==9)                    // _9
            begin
                msl <= 0;                 // _0
                if(msh==9)                // 99
                begin
                    cout1 <= 1;  msh <= 0;//00
                end
                else       msh <= msh + 1;//10
            end
            else                          // _1
            begin
                cout1 <= 0;  msl <= msl + 1;
            end
        end
    end
endmodule