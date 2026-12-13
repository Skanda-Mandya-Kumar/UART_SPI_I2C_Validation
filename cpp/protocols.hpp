#pragma once
#include <vector>
#include <stdexcept>
#include <cstdint>
inline std::vector<int> uart_frame(uint8_t v,int parity=-1,int stop=1){if(parity< -1||parity>1||stop<1||stop>2)throw std::invalid_argument("frame");std::vector<int>b{0};int p=0;for(int i=0;i<8;i++){int x=(v>>i)&1;b.push_back(x);p^=x;}if(parity>=0)b.push_back(p^parity);while(stop--)b.push_back(1);return b;}
struct Edge{int clock;bool sample;int mosi,miso;};
inline std::vector<Edge> spi_edges(uint8_t tx,uint8_t rx,int mode){if(mode<0||mode>3)throw std::invalid_argument("mode");std::vector<Edge> e;for(int i=7;i>=0;i--)for(int j=0;j<2;j++)e.push_back({(mode>>1)^(1-j),j==(mode&1),(tx>>i)&1,(rx>>i)&1});return e;}
inline unsigned i2c_address(unsigned a,bool read=false){if(a>=128)throw std::invalid_argument("address");return a*2+read;}
