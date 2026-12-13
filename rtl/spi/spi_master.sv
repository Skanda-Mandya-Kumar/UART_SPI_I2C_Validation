module spi_master #(parameter DIV=4,CPOL=0,CPHA=0)(input logic clk,reset,start,input logic [7:0] tx_data,input logic miso,output logic mosi,sclk,cs_n,busy,done,output logic [7:0] rx_data);
integer timer,edges;logic [7:0] tx;
always_ff @(posedge clk)begin
if(reset)begin sclk<=CPOL;cs_n<=1;busy<=0;done<=0;mosi<=0;rx_data<=0;timer<=0;edges<=0;tx<=0;end
else begin done<=0;
if(!busy)begin if(start)begin tx<=tx_data;mosi<=CPHA?0:tx_data[7];cs_n<=0;busy<=1;timer<=DIV-1;edges<=0;end end
else if(timer!=0)timer<=timer-1;
else if(edges==16)begin cs_n<=1;busy<=0;done<=1;end
else begin sclk<=!sclk;timer<=DIV-1;edges<=edges+1;
if((edges%2)==CPHA)rx_data<={rx_data[6:0],miso};
else if(CPHA)mosi<=tx[7-edges/2];else if(edges<15)mosi<=tx[6-edges/2];
end end end
endmodule
