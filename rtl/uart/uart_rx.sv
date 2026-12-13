module uart_rx #(parameter CLKS=16)(input logic clk,reset,rx,output logic [7:0] data,output logic valid,framing_error);
logic line;sync_bit sync(clk,reset,rx,line);
integer timer,bitno;logic [1:0] state;
always_ff @(posedge clk)begin
if(reset)begin state<=0;timer<=0;bitno<=0;data<=0;valid<=0;framing_error<=0;end
else begin valid<=0;framing_error<=0;
case(state)
0:if(!line)begin timer<=CLKS/2-1;state<=1;end
1:if(timer!=0)timer<=timer-1;else if(line)state<=0;else begin timer<=CLKS-1;bitno<=0;state<=2;end
2:if(timer!=0)timer<=timer-1;else begin data[bitno]<=line;timer<=CLKS-1;if(bitno==7)state<=3;else bitno<=bitno+1;end
3:if(timer!=0)timer<=timer-1;else begin valid<=line;framing_error<=!line;state<=0;end
endcase end end
endmodule
