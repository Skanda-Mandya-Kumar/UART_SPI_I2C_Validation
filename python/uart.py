def encode(value,parity=None,stop=1):
    if not 0<=value<256 or parity not in (None,"even","odd") or stop not in (1,2):raise ValueError("frame")
    bits=[(value>>i)&1 for i in range(8)]
    return [0]+bits+([] if parity is None else [sum(bits)%2 ^ int(parity=="odd")])+[1]*stop
def decode(bits,parity=None,stop=1):
    if len(bits)!=9+int(parity is not None)+stop or any(b not in (0,1) for b in bits):raise ValueError("length or level")
    value=sum(b<<i for i,b in enumerate(bits[1:9]))
    expected=encode(value,parity,stop)
    return value,{"framing":bits[0]!=0 or bits[-stop:]!=[1]*stop,"parity":parity is not None and bits[9]!=expected[9]}
