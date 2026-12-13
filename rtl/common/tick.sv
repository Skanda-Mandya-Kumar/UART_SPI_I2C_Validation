module tick #(parameter DIV=16)(input logic clk,reset,enable,output logic pulse);
integer count;
always_ff @(posedge clk)if(reset||!enable)begin count<=0;pulse<=0;end else if(count==DIV-1)begin count<=0;pulse<=1;end else begin count<=count+1;pulse<=0;end
endmodule
