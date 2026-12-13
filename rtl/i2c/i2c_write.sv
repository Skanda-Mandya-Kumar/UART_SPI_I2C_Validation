module i2c_write #(parameter DIV=8,TIMEOUT=1024)(input logic clk,reset,start,input logic [6:0] address,input logic [7:0] data,inout wire sda,scl,output logic busy,done,nack,timeout,arbitration_lost);
logic dl,cl;assign sda=dl?1'b0:1'bz;assign scl=cl?1'b0:1'bz;
integer timer,waits,bitno;logic [7:0] sh, payload;logic second;logic [3:0] state;
always_ff @(posedge clk)begin
if(reset)begin dl<=0;cl<=0;busy<=0;done<=0;nack<=0;timeout<=0;arbitration_lost<=0;state<=0;timer<=0;waits<=0;bitno<=0;sh<=0;payload<=0;second<=0;end
else begin done<=0;
if(state==0)begin if(start)begin busy<=1;nack<=0;timeout<=0;arbitration_lost<=0;sh<={address,1'b0};payload<=data;second<=0;bitno<=7;waits<=0;state<=1;end end
else if((state==1&&(sda!==1'b1||scl!==1'b1))||((state==4||state==7||state==10)&&scl!==1'b1))begin
if(waits==TIMEOUT-1)begin timeout<=1;busy<=0;done<=1;dl<=0;cl<=0;state<=0;end else waits<=waits+1;
end else if(timer!=0)timer<=timer-1;
else begin waits<=0;timer<=DIV-1;
case(state)
1:begin dl<=1;state<=2;end
2:begin cl<=1;state<=3;end
3:begin dl<=!sh[bitno];cl<=0;state<=4;end
4:if(sh[bitno]&&sda!==1'b1)begin arbitration_lost<=1;dl<=0;cl<=0;busy<=0;done<=1;state<=0;end else begin cl<=1;if(bitno==0)state<=5;else begin bitno<=bitno-1;state<=3;end end
5:begin dl<=0;state<=6;end
6:begin cl<=0;state<=7;end
7:begin cl<=1;if(sda!==1'b0)begin nack<=1;state<=8;end else if(!second)begin second<=1;sh<=payload;bitno<=7;state<=3;end else state<=8;end
8:begin dl<=1;state<=9;end
9:begin cl<=0;state<=10;end
10:begin dl<=0;state<=11;end
11:begin busy<=0;done<=1;state<=0;end
default:state<=0;
endcase end end end
endmodule
