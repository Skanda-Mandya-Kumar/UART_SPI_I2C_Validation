module sync_bit(input logic clk,reset,async_in,output logic synced);
(* ASYNC_REG="TRUE" *) logic stage;
always_ff @(posedge clk) if(reset) begin stage<=1; synced<=1; end else begin stage<=async_in; synced<=stage; end
endmodule
