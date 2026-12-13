module tb_i2c;
logic clk=0,reset=1,start=0;tri1 sda,scl;wire busy,done,nack,timeout,lost;
always #5 clk=~clk;
i2c_write dut(clk,reset,start,7'h50,8'h42,sda,scl,busy,done,nack,timeout,lost);
initial begin repeat(3)@(negedge clk);reset=0;start=1;@(negedge clk);start=0;wait(done);if(!nack||timeout||lost)$fatal(1,"expected absent target NACK");$finish;end
initial begin #100000;$fatal(1,"timeout");end
endmodule
