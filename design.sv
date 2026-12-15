// Code your design here
module seq_dctr(input clk,rst,din,output reg d_out);
  
  reg[1:0] state,next_state;
  
  always@(posedge clk or posedge rst)
    begin
      if(rst)
        state <= 2'b00;
      else
        state <= next_state;
    end
  always@(*)begin
    next_state = state;
    d_out=0;
    
    case(state)
      
      2'b00:begin
        if(din)
          next_state =2'b01;
        else
          next_state=2'b00;
      end
      2'b01:begin
        if(din)
          next_state=2'b01;
        else
          next_state=2'b10;
      end
      2'b10:begin
        if(din)
          next_state=2'b11;
        else
          next_state=2'b00;
      end
      2'b11:begin
        if(din)begin
          d_out =1;
          next_state=2'b01;
      end
      else begin
        next_state=2'b10;
      end
      end
      
      default:begin
        next_state=2'b00;
        d_out=0;
      end
    endcase
  end
endmodule 