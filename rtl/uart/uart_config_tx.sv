module uart_config_tx #(parameter CLKS=16)(input logic clk,reset,start,input logic [7:0] data,input logic parity_enable,odd,two_stop,output logic tx,busy);
logic [11:0] frame;integer timer,index,length;
always_ff @(posedge clk) if(reset)begin tx<=1;busy<=0;timer<=0;index<=0;length<=0;frame<=0;end else if(!busy)begin if(start)begin frame<={2'b11,(parity_enable?((^data)^odd):1'b1),data,1'b0};length<=10+int'(parity_enable)+int'(two_stop);index<=0;timer<=CLKS-1;tx<=0;busy<=1;end end else if(timer>0)timer<=timer-1;else if(index+1==length)begin busy<=0;tx<=1;end else begin index<=index+1;tx<=frame[index+1];timer<=CLKS-1;end
endmodule
