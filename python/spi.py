def transfer(tx,rx,mode=0,width=8,lsb=False):
    if mode not in range(4) or width<1 or not 0<=tx<2**width or not 0<=rx<2**width:raise ValueError("SPI")
    cpol,cpha=mode>>1,mode&1
    order=list(range(width)) if lsb else list(range(width-1,-1,-1))
    return [{"edge":edge,"sclk":cpol^(1-edge),"sample":edge==cpha,"mosi":(tx>>i)&1,"miso":(rx>>i)&1} for i in order for edge in (0,1)]
