def uart_flip(bits,index):
    out=list(bits);out[index]^=1;return out
def spi_sample(edges,phase):
    return [e["miso"] for e in edges if e["edge"]==phase]
def i2c_arbitration(sent,released_bus):
    return any(a==1 and b==0 for a,b in zip(sent,released_bus,strict=True))
def stretch_timeout(cycles,limit):
    return cycles>=limit
