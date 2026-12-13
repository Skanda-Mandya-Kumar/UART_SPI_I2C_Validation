module irq_status #(parameter W=8)(input logic clk,reset,input logic [W-1:0] events,clear,enable,output logic [W-1:0] status,output logic irq);
always_ff @(posedge clk)if(reset)status<=0;else status<=(status&~clear)|events;
assign irq=|(status&enable);
endmodule
