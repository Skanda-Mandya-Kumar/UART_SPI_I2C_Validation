module fifo #(parameter W=8,D=8)(input logic clk,reset,push,pop,input logic [W-1:0] din,output logic [W-1:0] dout,output logic full,empty);
localparam A=D<=1?1:$clog2(D);
logic [W-1:0] mem[0:D-1];logic [A-1:0] r,w;logic [$clog2(D+1)-1:0] count;
wire take=pop&&!empty,put=push&&(!full||take);
assign full=count==D;assign empty=count==0;assign dout=mem[r];
always_ff @(posedge clk) if(reset)begin r<=0;w<=0;count<=0;end else begin
if(put)begin mem[w]<=din;w<=w==D-1?0:w+1'b1;end
if(take)r<=r==D-1?0:r+1'b1;
case({put,take}) 2'b10:count<=count+1'b1;2'b01:count<=count-1'b1;default:count<=count;endcase
end
endmodule
