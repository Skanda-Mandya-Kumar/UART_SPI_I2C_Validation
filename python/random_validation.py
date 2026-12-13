import random
from uart import encode,decode
from spi import transfer
def run(seed=42,n=1000):
    rng=random.Random(seed);coverage=set()
    for _ in range(n):
        x=rng.randrange(256);p=rng.choice([None,"even","odd"]);stop=rng.choice([1,2]);m=rng.randrange(4)
        assert decode(encode(x,p,stop),p,stop)==(x,{"framing":False,"parity":False})
        e=transfer(x,0,m);assert sum(b["mosi"]<<(7-i) for i,b in enumerate(v for v in e if v["sample"]))==x
        coverage.add((p,stop,m))
    return coverage
if __name__=="__main__":print("Covered configuration combinations:",len(run()))
