`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/25 12:15:55
// Design Name: 
// Module Name: pingpong_screen_pic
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


module pingpong_screen_pic(
    input  logic clk, reset,     //clk: 屏幕60Hz刷新频率
    input  logic btnUp, btnDown, //控制Bar上下移动
    input  logic videoOn,
    input  logic [10:0] pix_x, pix_y, //扫描屏幕坐标
    output logic [3:0] red, green, blue
);
     
    localparam 
      MAX_X = 800,  MAX_Y = 600,  
      // 屏幕参数
      H_SYNC    =  120, // horizontal sync width
      H_BACK    =  56, // left border (back porch) 
      H_SYNC_START = H_SYNC + H_BACK, //行显示后沿
      V_SYNC    =   6, // vertical sync lines
      V_TOP     =  37, // vertical top border  
      V_SYNC_START = V_SYNC + V_TOP, //场显示后沿 
      // === wall === 
      WALL_X_L = H_SYNC_START + 30, // left boundary
      WALL_X_R = H_SYNC_START + 40, // right boundary  
      // === bar === 
      BAR_X_L = H_SYNC_START + 600, // left boundary
      BAR_X_R = H_SYNC_START + 605, // right boundary   
      BAR_Y_SIZE = 70,              // bar 的高度
      BAR_Y_T = V_SYNC_START + MAX_Y/2 - BAR_Y_SIZE/2, 
      BAR_Y_B = BAR_Y_T + BAR_Y_SIZE -1, // bottom boundary 
      BAR_V = 4,                    // 每次移动 bar 的距离  
      // === ball ===
      BALL_SIZE = 8, 
      BALL_X_L = H_SYNC_START + 580,       // left boundary 
      BALL_X_R = BALL_X_L + BALL_SIZE - 1, // right boundary 
      BALL_Y_T = V_SYNC_START + MAX_Y/2 -BALL_SIZE/2,//top boundary 
      BALL_Y_B = BALL_Y_T + BALL_SIZE - 1,       // bottom boundary 
      BALL_V = 2;                          // 每次移动 ball 的距离
         
    logic wallOn, barOn, ballOn;
    logic [3:0] wall_r, wall_g, wall_b;
    logic [3:0] bar_r,  bar_g,  bar_b; 
    logic [3:0] ball_r, ball_g, ball_b;
    
    // === wall === 
      logic [10:0] WALL_1_1_L, WALL_1_1_R, WALL_1_1_U, WALL_1_1_D;
      logic [10:0] WALL_1_2_L, WALL_1_2_R, WALL_1_2_U, WALL_1_2_D;
      logic [10:0] WALL_1_3_L, WALL_1_3_R, WALL_1_3_U, WALL_1_3_D;
      logic [10:0] WALL_1_4_L, WALL_1_4_R, WALL_1_4_U, WALL_1_4_D;
      
      logic [10:0] WALL_2_1_L, WALL_2_1_R, WALL_2_1_U, WALL_2_1_D;
      logic [10:0] WALL_2_2_L, WALL_2_2_R, WALL_2_2_U, WALL_2_2_D;
      logic [10:0] WALL_2_3_L, WALL_2_3_R, WALL_2_3_U, WALL_2_3_D;
      logic [10:0] WALL_2_4_L, WALL_2_4_R, WALL_2_4_U, WALL_2_4_D;
      
      logic [10:0] WALL_3_1_L, WALL_3_1_R, WALL_3_1_U, WALL_3_1_D;
      logic [10:0] WALL_3_2_L, WALL_3_2_R, WALL_3_2_U, WALL_3_2_D;
      logic [10:0] WALL_3_3_L, WALL_3_3_R, WALL_3_3_U, WALL_3_3_D;
      logic [10:0] WALL_3_4_L, WALL_3_4_R, WALL_3_4_U, WALL_3_4_D;

      initial
      begin
      WALL_1_1_L = H_SYNC_START +  30; // left boundary
      WALL_1_1_R = H_SYNC_START +  40; // right boundary  
      WALL_1_1_U = V_SYNC_START +   0; // up boundary
      WALL_1_1_D = V_SYNC_START + 144; // down boundary
      
      WALL_1_2_L = H_SYNC_START +  30; // left boundary
      WALL_1_2_R = H_SYNC_START +  40; // right boundary  
      WALL_1_2_U = V_SYNC_START + 152; // up boundary
      WALL_1_2_D = V_SYNC_START + 296; // down boundary
      
      WALL_1_3_L = H_SYNC_START +  30; // left boundary
      WALL_1_3_R = H_SYNC_START +  40; // right boundary  
      WALL_1_3_U = V_SYNC_START + 304; // up boundary
      WALL_1_3_D = V_SYNC_START + 448; // down boundary
      
      WALL_1_4_L = H_SYNC_START +  30; // left boundary
      WALL_1_4_R = H_SYNC_START +  40; // right boundary  
      WALL_1_4_U = V_SYNC_START + 456; // up boundary
      WALL_1_4_D = V_SYNC_START + 600; // down boundary
      
      
      WALL_2_1_L = H_SYNC_START +  50; // left boundary
      WALL_2_1_R = H_SYNC_START +  60; // right boundary  
      WALL_2_1_U = V_SYNC_START +   0; // up boundary
      WALL_2_1_D = V_SYNC_START + 144; // down boundary
      
      WALL_2_2_L = H_SYNC_START +  50; // left boundary
      WALL_2_2_R = H_SYNC_START +  60; // right boundary  
      WALL_2_2_U = V_SYNC_START + 152; // up boundary
      WALL_2_2_D = V_SYNC_START + 296; // down boundary
      
      WALL_2_3_L = H_SYNC_START +  50; // left boundary
      WALL_2_3_R = H_SYNC_START +  60; // right boundary  
      WALL_2_3_U = V_SYNC_START + 304; // up boundary
      WALL_2_3_D = V_SYNC_START + 448; // down boundary
      
      WALL_2_4_L = H_SYNC_START +  50; // left boundary
      WALL_2_4_R = H_SYNC_START +  60; // right boundary  
      WALL_2_4_U = V_SYNC_START + 456; // up boundary
      WALL_2_4_D = V_SYNC_START + 600; // down boundary
      
      WALL_3_1_L = H_SYNC_START +  70; // left boundary
      WALL_3_1_R = H_SYNC_START +  80; // right boundary  
      WALL_3_1_U = V_SYNC_START +   0; // up boundary
      WALL_3_1_D = V_SYNC_START + 144; // down boundary
      
      WALL_3_2_L = H_SYNC_START +  70; // left boundary
      WALL_3_2_R = H_SYNC_START +  80; // right boundary  
      WALL_3_2_U = V_SYNC_START + 152; // up boundary
      WALL_3_2_D = V_SYNC_START + 296; // down boundary
      
      WALL_3_3_L = H_SYNC_START +  70; // left boundary
      WALL_3_3_R = H_SYNC_START +  80; // right boundary  
      WALL_3_3_U = V_SYNC_START + 304; // up boundary
      WALL_3_3_D = V_SYNC_START + 448; // down boundary
      
      WALL_3_4_L = H_SYNC_START +  70; // left boundary
      WALL_3_4_R = H_SYNC_START +  80; // right boundary  
      WALL_3_4_U = V_SYNC_START + 456; // up boundary
      WALL_3_4_D = V_SYNC_START + 600; // down boundary
      end
      
    logic wall_1_1_on, wall_1_2_on, wall_1_3_on, wall_1_4_on,
          wall_2_1_on, wall_2_2_on, wall_2_3_on, wall_2_4_on,
          wall_3_1_on, wall_3_2_on, wall_3_3_on, wall_3_4_on;
       
    // (wall) : pixel within wall 
    assign wall_1_1_on = (WALL_1_1_L <= pix_x) && (pix_x <= WALL_1_1_R) &&
                       (WALL_1_1_U <= pix_y) && (pix_y <= WALL_1_1_D); 
    assign wall_1_2_on = (WALL_1_2_L <= pix_x) && (pix_x <= WALL_1_2_R) &&
                       (WALL_1_2_U <= pix_y) && (pix_y <= WALL_1_2_D); 
    assign wall_1_3_on = (WALL_1_3_L <= pix_x) && (pix_x <= WALL_1_3_R) &&
                       (WALL_1_3_U <= pix_y) && (pix_y <= WALL_1_3_D); 
    assign wall_1_4_on = (WALL_1_4_L <= pix_x) && (pix_x <= WALL_1_4_R) &&
                       (WALL_1_4_U <= pix_y) && (pix_y <= WALL_1_4_D);        
    assign wall_2_1_on = (WALL_2_1_L <= pix_x) && (pix_x <= WALL_2_1_R) &&
                       (WALL_2_1_U <= pix_y) && (pix_y <= WALL_2_1_D); 
    assign wall_2_2_on = (WALL_2_2_L <= pix_x) && (pix_x <= WALL_2_2_R) &&
                       (WALL_2_2_U <= pix_y) && (pix_y <= WALL_2_2_D); 
    assign wall_2_3_on = (WALL_2_3_L <= pix_x) && (pix_x <= WALL_2_3_R) &&
                       (WALL_2_3_U <= pix_y) && (pix_y <= WALL_2_3_D); 
    assign wall_2_4_on = (WALL_2_4_L <= pix_x) && (pix_x <= WALL_2_4_R) &&
                       (WALL_2_4_U <= pix_y) && (pix_y <= WALL_2_4_D);   
    assign wall_3_1_on = (WALL_3_1_L <= pix_x) && (pix_x <= WALL_3_1_R) &&
                       (WALL_3_1_U <= pix_y) && (pix_y <= WALL_3_1_D); 
    assign wall_3_2_on = (WALL_3_2_L <= pix_x) && (pix_x <= WALL_3_2_R) &&
                       (WALL_3_2_U <= pix_y) && (pix_y <= WALL_3_2_D); 
    assign wall_3_3_on = (WALL_3_3_L <= pix_x) && (pix_x <= WALL_3_3_R) &&
                       (WALL_3_3_U <= pix_y) && (pix_y <= WALL_3_3_D); 
    assign wall_3_4_on = (WALL_3_4_L <= pix_x) && (pix_x <= WALL_3_4_R) &&
                       (WALL_3_4_U <= pix_y) && (pix_y <= WALL_3_4_D);        

    assign wall_r = 4'b0000; 
    assign wall_g = 4'b0000; 
    assign wall_b = 4'b1111; // blue
    
    // (bar) :  pixel within bar 
    logic [10:0] bar_y_t, bar_y_b; // bar top, bottom boundary
    
    // new bar y-position 
    always @(posedge clk, posedge reset)
    begin
        if (reset)
        begin
            bar_y_t <= BAR_Y_T;
        end
        else if (btnDown & (bar_y_b <= (V_SYNC_START+MAX_Y-1-BAR_V))) 
            bar_y_t <= bar_y_t + BAR_V; // move down 
        else if (btnUp & (bar_y_t >= (V_SYNC_START+BAR_V)))
            bar_y_t <= bar_y_t - BAR_V; // move up 
    end     

    assign bar_y_b = bar_y_t + BAR_Y_SIZE - 1;
    
    assign barOn = ((BAR_X_L<=pix_x) && (pix_x<=BAR_X_R) &&
                    (bar_y_t<=pix_y) && (pix_y<=bar_y_b)); //变量
    assign bar_r = 4'b0000; 
    assign bar_g = 4'b1111; // green
    assign bar_b = 4'b0000; 
/*       
    // (ball): pixel within squared ball 
    assign ballOn = ((BALL_X_L<=pix_x) && (pix_x<=BALL_X_R) && 
                     (BALL_Y_T<=pix_y) && (pix_y<=BALL_Y_B));
    assign ball_r = 4'b1111; // red
    assign ball_g = 4'b0000; 
    assign ball_b = 4'b0000; 
*/    
    // （round ball）    
    logic [10:0] ball_x_l, ball_x_r; // ball left, right boundary
    logic [10:0] ball_y_t, ball_y_b; // ball top, bottom boundary
    logic [10:0] ball_dx , ball_dy ; // ball x, y 增量 
        
    // new ball x,y-position 
    always @(posedge clk, posedge reset)    begin
        if (reset)   begin
            ball_x_l <= BALL_X_L;
            ball_y_t <= BALL_Y_T;
            ball_dx  <= -1 * BALL_V;
            ball_dy  <= -1 * BALL_V;
            WALL_1_1_L <= H_SYNC_START +  30; // left boundary
            WALL_1_1_R <= H_SYNC_START +  40; // right boundary  
            WALL_1_1_U <= V_SYNC_START +   0; // up boundary
            WALL_1_1_D <= V_SYNC_START + 144; // down boundary
      
            WALL_1_2_L <= H_SYNC_START +  30; // left boundary
            WALL_1_2_R <= H_SYNC_START +  40; // right boundary  
            WALL_1_2_U <= V_SYNC_START + 152; // up boundary
            WALL_1_2_D <= V_SYNC_START + 296; // down boundary
      
            WALL_1_3_L <= H_SYNC_START +  30; // left boundary
            WALL_1_3_R <= H_SYNC_START +  40; // right boundary  
            WALL_1_3_U <= V_SYNC_START + 304; // up boundary
            WALL_1_3_D <= V_SYNC_START + 448; // down boundary
      
            WALL_1_4_L <= H_SYNC_START +  30; // left boundary
            WALL_1_4_R <= H_SYNC_START +  40; // right boundary  
            WALL_1_4_U <= V_SYNC_START + 456; // up boundary
            WALL_1_4_D <= V_SYNC_START + 600; // down boundary
      
      
            WALL_2_1_L <= H_SYNC_START +  50; // left boundary
            WALL_2_1_R <= H_SYNC_START +  60; // right boundary  
            WALL_2_1_U <= V_SYNC_START +   0; // up boundary
            WALL_2_1_D <= V_SYNC_START + 144; // down boundary
      
            WALL_2_2_L <= H_SYNC_START +  50; // left boundary
            WALL_2_2_R <= H_SYNC_START +  60; // right boundary  
            WALL_2_2_U <= V_SYNC_START + 152; // up boundary
            WALL_2_2_D <= V_SYNC_START + 296; // down boundary
      
            WALL_2_3_L <= H_SYNC_START +  50; // left boundary
            WALL_2_3_R <= H_SYNC_START +  60; // right boundary  
            WALL_2_3_U <= V_SYNC_START + 304; // up boundary
            WALL_2_3_D <= V_SYNC_START + 448; // down boundary
      
            WALL_2_4_L <= H_SYNC_START +  50; // left boundary
            WALL_2_4_R <= H_SYNC_START +  60; // right boundary  
            WALL_2_4_U <= V_SYNC_START + 456; // up boundary
            WALL_2_4_D <= V_SYNC_START + 600; // down boundary
      
            WALL_3_1_L <= H_SYNC_START +  70; // left boundary
            WALL_3_1_R <= H_SYNC_START +  80; // right boundary  
            WALL_3_1_U <= V_SYNC_START +   0; // up boundary
            WALL_3_1_D <= V_SYNC_START + 144; // down boundary
      
            WALL_3_2_L <= H_SYNC_START +  70; // left boundary
            WALL_3_2_R <= H_SYNC_START +  80; // right boundary  
            WALL_3_2_U <= V_SYNC_START + 152; // up boundary
            WALL_3_2_D <= V_SYNC_START + 296; // down boundary
      
            WALL_3_3_L <= H_SYNC_START +  70; // left boundary
            WALL_3_3_R <= H_SYNC_START +  80; // right boundary  
            WALL_3_3_U <= V_SYNC_START + 304; // up boundary
            WALL_3_3_D <= V_SYNC_START + 448; // down boundary
      
            WALL_3_4_L <= H_SYNC_START +  70; // left boundary
            WALL_3_4_R <= H_SYNC_START +  80; // right boundary  
            WALL_3_4_U <= V_SYNC_START + 456; // up boundary
            WALL_3_4_D <= V_SYNC_START + 600; // down boundary
        end
        else   begin
            ball_x_l <= ball_x_l + ball_dx;
            ball_y_t <= ball_y_t + ball_dy;
            // ------------------ ball bounce back -----------------------
            if (ball_y_t <= V_SYNC_START)              //reach top screen
                ball_dy <= BALL_V;
            else if (ball_y_b >= V_SYNC_START + MAX_Y) //reach bottom screen 
                ball_dy <= -1 * BALL_V;
            else if (ball_x_l <= WALL_X_R)             //reach left wall 
                ball_dx <= BALL_V;                                       
            else if ((ball_x_r >= BAR_X_L) &&          //reach right bar
                     (ball_x_r <= BAR_X_R) &&   
                     (ball_y_b >= bar_y_t) &&  (ball_y_t <= bar_y_b))
                ball_dx <= -1 * BALL_V;                             
            else if (ball_x_r >= H_SYNC_START + MAX_X) //reach right screen
                ball_dx <= -1 * BALL_V;      
                
            else if ((ball_x_l <= WALL_1_1_R) && (ball_y_t >= WALL_1_1_U) && (ball_y_b <= WALL_1_1_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_1_1_L <= 0; // left boundary
                    WALL_1_1_R <= 0; // right boundary  
                    WALL_1_1_U <= 0; // up boundary
                    WALL_1_1_D <= 0; // down boundary
                end
                
            else if ((ball_x_l <= WALL_1_2_R) && (ball_y_t >= WALL_1_2_U) && (ball_y_b <= WALL_1_2_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_1_2_L <= 0; // left boundary
                    WALL_1_2_R <= 0; // right boundary  
                    WALL_1_2_U <= 0; // up boundary
                    WALL_1_2_D <= 0; // down boundary
                end
                
            else if ((ball_x_l <= WALL_1_3_R) && (ball_y_t >= WALL_1_3_U) && (ball_y_b <= WALL_1_3_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_1_3_L <= 0; // left boundary
                    WALL_1_3_R <= 0; // right boundary  
                    WALL_1_3_U <= 0; // up boundary
                    WALL_1_3_D <= 0; // down boundary
                end
                
            else if ((ball_x_l <= WALL_1_4_R) && (ball_y_t >= WALL_1_4_U) && (ball_y_b <= WALL_1_4_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_1_4_L <= 0; // left boundary
                    WALL_1_4_R <= 0; // right boundary  
                    WALL_1_4_U <= 0; // up boundary
                    WALL_1_4_D <= 0; // down boundary
                end
    
                
            else if ((ball_x_l <= WALL_2_1_R) && (ball_y_t >= WALL_2_1_U) && (ball_y_b <= WALL_2_1_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_2_1_L <= 0; // left boundary
                    WALL_2_1_R <= 0; // right boundary  
                    WALL_2_1_U <= 0; // up boundary
                    WALL_2_1_D <= 0; // down boundary
                end 
                
            else if ((ball_x_l <= WALL_2_2_R) && (ball_y_t >= WALL_2_2_U) && (ball_y_b <= WALL_2_2_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_2_2_L <= 0; // left boundary
                    WALL_2_2_R <= 0; // right boundary  
                    WALL_2_2_U <= 0; // up boundary
                    WALL_2_2_D <= 0; // down boundary
                end  
            
            else if ((ball_x_l <= WALL_2_3_R) && (ball_y_t >= WALL_2_3_U) && (ball_y_b <= WALL_2_3_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_2_3_L <= 0; // left boundary
                    WALL_2_3_R <= 0; // right boundary  
                    WALL_2_3_U <= 0; // up boundary
                    WALL_2_3_D <= 0; // down boundary
                end 
                
            else if ((ball_x_l <= WALL_2_4_R) && (ball_y_t >= WALL_2_4_U) && (ball_y_b <= WALL_2_4_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_2_4_L <= 0; // left boundary
                    WALL_2_4_R <= 0; // right boundary  
                    WALL_2_4_U <= 0; // up boundary
                    WALL_2_4_D <= 0; // down boundary
                end 
                   
            else if ((ball_x_l <= WALL_3_1_R) && (ball_y_t >= WALL_3_1_U) && (ball_y_b <= WALL_3_1_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_3_1_L <= 0; // left boundary
                    WALL_3_1_R <= 0; // right boundary  
                    WALL_3_1_U <= 0; // up boundary
                    WALL_3_1_D <= 0; // down boundary
                end    
            
            else if ((ball_x_l <= WALL_3_2_R) && (ball_y_t >= WALL_3_2_U) && (ball_y_b <= WALL_3_2_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_3_2_L <= 0; // left boundary
                    WALL_3_2_R <= 0; // right boundary  
                    WALL_3_2_U <= 0; // up boundary
                    WALL_3_2_D <= 0; // down boundary
                end             
            
            else if ((ball_x_l <= WALL_3_3_R) && (ball_y_t >= WALL_3_3_U) && (ball_y_b <= WALL_3_3_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_3_3_L <= 0; // left boundary
                    WALL_3_3_R <= 0; // right boundary  
                    WALL_3_3_U <= 0; // up boundary
                    WALL_3_3_D <= 0; // down boundary
                end  
                
            else if ((ball_x_l <= WALL_3_4_R) && (ball_y_t >= WALL_3_4_U) && (ball_y_b <= WALL_3_4_D))   
                begin
                    ball_dx <= BALL_V; 
                    WALL_3_4_L <= 0; // left boundary
                    WALL_3_4_R <= 0; // right boundary  
                    WALL_3_4_U <= 0; // up boundary
                    WALL_3_4_D <= 0; // down boundary
                end          
        end
     end               
        
     assign ball_x_r = ball_x_l + BALL_SIZE - 1; 
     assign ball_y_b = ball_y_t + BALL_SIZE - 1;
     
    logic [2:0] rom_addr, rom_col; // ROM中8行、8列
    logic rom_bit;                 // ROM中每个像素值
    logic [7:0] rom_data;
        
    always_comb       // round ball image ROM 
        case (rom_addr) 
            3'h0: rom_data = 8'b0011_1100; //   **** 
            3'h1: rom_data = 8'b0111_1110; //  ****** 
            3'h2: rom_data = 8'b1111_1111; // ******** 
            3'h3: rom_data = 8'b1111_1111; // ******** 
            3'h4: rom_data = 8'b1111_1111; // ******** 
            3'h5: rom_data = 8'b1111_1111; // ******** 
            3'h6: rom_data = 8'b0111_1110; //  ****** 
            3'h7: rom_data = 8'b0011_1100; //   **** 
        endcase  
    
    assign rom_col  = pix_x[2:0] - ball_x_l[2:0]; // ROM列
    assign rom_addr = pix_y[2:0] - ball_y_t[2:0]; // ROM行
    assign rom_bit  = rom_data[rom_col]; //ROMaddr行中col列值  
         
    // pixel within ball
    assign ballOn = ((ball_x_l<=pix_x) && (pix_x<=ball_x_r) &&  //变量
                     (ball_y_t<=pix_y) && (pix_y<=ball_y_b)) &  //变量 
                     rom_bit;  // round ball
    assign ball_r = 4'b1111; // red
    assign ball_g = 4'b0000; // red
    assign ball_b = 4'b0000; // red    
        
    always_comb   // ===== rgb 输出 ======
        if (~videoOn) 
        begin
            red   = 4'b0000; // blank
            green = 4'b0000; // blank
            blue  = 4'b0000; // blank
        end
        else if (wall_1_1_on || wall_1_2_on || wall_1_3_on || wall_1_4_on || wall_2_1_on || wall_2_2_on || wall_2_3_on || wall_2_4_on || 
            wall_3_1_on || wall_3_2_on || wall_3_3_on || wall_3_4_on )
        begin
            red   = wall_r;
            green = wall_g; 
            blue  = wall_b; 
        end
        else if (ballOn)
        begin
            red   = ball_r;
            green = ball_g;
            blue  = ball_b;
        end
        else if (barOn)
        begin
            red   = bar_r;
            green = bar_g;
            blue  = bar_b;
        end
        else
        begin // gray background
            red   = 4'b1110; 
            green = 4'b1110; 
            blue  = 4'b1110; 
        end
endmodule
