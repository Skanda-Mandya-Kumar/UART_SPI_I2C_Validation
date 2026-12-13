module uart_tx #(parameter CLKS=16)(input logic clk,reset,start,input logic [7:0] data,output logic tx,busy);
logic [9:0] frame;integer timer,bitno;
always_ff @(posedge clk)begin
if(reset)begin tx<=1;busy<=0;timer<=0;bitno<=0;frame<=0;end
else if(!busy)begin if(start)begin frame<={1'b1,data,1'b0};tx<=0;busy<=1;timer<=CLKS-1;bitno<=0;end end
else if(timer!=0)timer<=timer-1;
else if(bitno==9)begin busy<=0;tx<=1;end
else begin bitno<=bitno+1;tx<=frame[bitno+1];timer<=CLKS-1;end
end
endmodule
