module serial_mmio #(parameter UART_CLKS=868,SPI_DIV=8,I2C_DIV=250)(input logic clk,reset,wr,rd,input logic [7:0] addr,input logic [31:0] wdata,output logic [31:0] rdata,output logic irq,input logic uart_rx_pin,output wire uart_tx_pin,spi_mosi,spi_sclk,spi_cs_n,input logic spi_miso,inout wire sda,scl);
logic [7:0] udata,sdata,idata;logic [6:0] target;wire ub,uv,ue,sb,sd,ib,id,na,to,al;wire [7:0] ur,sr;logic [7:0] last_u,last_s;logic [7:0] mask;wire [7:0] status;
wire us=wr&&addr==8'h08&&!ub,ss=wr&&addr==8'h48&&!sb,is=wr&&addr==8'h88&&!ib;
uart_tx #(.CLKS(UART_CLKS)) ut(clk,reset,us,wdata[7:0],uart_tx_pin,ub);
uart_rx #(.CLKS(UART_CLKS)) ux(clk,reset,uart_rx_pin,ur,uv,ue);
spi_master #(.DIV(SPI_DIV)) sp(clk,reset,ss,wdata[7:0],spi_miso,spi_mosi,spi_sclk,spi_cs_n,sb,sd,sr);
i2c_write #(.DIV(I2C_DIV)) ic(clk,reset,is,target,wdata[7:0],sda,scl,ib,id,na,to,al);
irq_status irqreg(clk,reset,{2'b0,(id&&(na||to||al)),id,sd,ue,uv,(wr&&addr==8'h08&&ub)},(wr&&addr==8'hc4)?wdata[7:0]:8'b0,mask,status,irq);
always_ff @(posedge clk)if(reset)begin target<=0;mask<=0;last_u<=0;last_s<=0;end else begin if(wr&&addr==8'h90&&!ib)target<=wdata[6:0];if(wr&&addr==8'hc0)mask<=wdata[7:0];if(uv)last_u<=ur;if(sd)last_s<=sr;end
always_comb begin rdata=0;if(rd)case(addr)
8'h04:rdata={30'b0,ue,ub};8'h0c:rdata={24'b0,last_u};8'h44:rdata={31'b0,sb};8'h4c:rdata={24'b0,last_s};8'h84:rdata={28'b0,al,to,na,ib};8'h90:rdata={25'b0,target};8'hc0:rdata={24'b0,mask};8'hc4:rdata={24'b0,status};default:rdata=0;endcase end
endmodule
