module tb_irq;
logic clk=0,reset=1;logic [7:0] events=0,clear=0,enable=0;wire [7:0] status;wire irq;
always #5 clk=~clk;
irq_status dut(clk,reset,events,clear,enable,status,irq);
initial begin @(negedge clk);reset=0;events=1;@(negedge clk);events=0;if(status!=1||irq)$fatal;enable=1;#1;if(!irq)$fatal;clear=1;@(negedge clk);if(status||irq)$fatal;$finish;end
endmodule
