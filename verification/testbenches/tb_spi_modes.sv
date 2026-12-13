module tb_spi_modes;
logic clk=0,reset=1,start=0;wire [3:0] done;wire [7:0] rx[0:3];
always #5 clk=~clk;
for(genvar m=0;m<4;m++)begin:g
wire mosi,sclk,cs,busy;
spi_master #(.DIV(4),.CPOL(m/2),.CPHA(m%2)) dut(clk,reset,start,8'h96,mosi,mosi,sclk,cs,busy,done[m],rx[m]);
end
initial begin @(negedge clk);reset=0;start=1;@(negedge clk);start=0;wait(&done);for(integer i=0;i<4;i++)if(rx[i]!==8'h96)$fatal(1,"mode %d",i);$finish;end
initial begin #100000;$fatal;end
endmodule
