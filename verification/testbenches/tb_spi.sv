module tb_spi;
logic clk=0,reset=1,start=0;wire mosi,sclk,cs,busy,done;wire [7:0] rx;
always #5 clk=~clk;
spi_master #(.DIV(4)) dut(clk,reset,start,8'ha5,mosi,mosi,sclk,cs,busy,done,rx);
initial begin repeat(3)@(negedge clk);reset=0;start=1;@(negedge clk);start=0;wait(done);if(rx!==8'ha5)$fatal(1,"SPI mismatch");$finish;end
initial begin #100000;$fatal(1,"timeout");end
endmodule
