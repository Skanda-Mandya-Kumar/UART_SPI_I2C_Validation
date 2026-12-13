module tb_fifo;
logic clk=0,reset=1,push=0,pop=0;logic [7:0] din=0;wire [7:0] dout;wire full,empty;
always #5 clk=~clk;
fifo #(.D(2)) dut(clk,reset,push,pop,din,dout,full,empty);
initial begin @(negedge clk);reset=0;push=1;din=42;@(negedge clk);din=43;@(negedge clk);if(!full||dout!=42)$fatal;din=99;@(negedge clk);push=0;pop=1;@(negedge clk);if(dout!=43)$fatal;@(negedge clk);if(!empty)$fatal;$finish;end
endmodule
