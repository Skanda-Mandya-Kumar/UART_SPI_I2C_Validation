module tb_uart;
logic clk=0,reset=1,start=0;logic [7:0] data=8'h41;wire tx,busy,valid,error;wire [7:0] received;
always #5 clk=~clk;
uart_tx #(.CLKS(16)) a(clk,reset,start,data,tx,busy);
uart_rx #(.CLKS(16)) b(clk,reset,tx,received,valid,error);
initial begin repeat(3)@(negedge clk);reset=0;start=1;@(negedge clk);start=0;wait(valid);if(received!==data||error)$fatal(1,"UART mismatch");$finish;end
initial begin #100000;$fatal(1,"timeout");end
endmodule
