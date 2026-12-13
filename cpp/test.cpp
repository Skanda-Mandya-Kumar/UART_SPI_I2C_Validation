#include "protocols.hpp"
#include <iostream>
int main(){for(int x=0;x<256;x++){auto b=uart_frame(x);int y=0;for(int i=0;i<8;i++)y|=b[i+1]<<i;if(y!=x||b.front()!=0||b.back()!=1)return 1;}for(int m=0;m<4;m++){int x=0;for(auto e:spi_edges(165,60,m))if(e.sample)x=(x<<1)|e.mosi;if(x!=165)return 2;}if(i2c_address(0x50,true)!=0xa1)return 3;std::cout<<"reference checks passed\n";}
