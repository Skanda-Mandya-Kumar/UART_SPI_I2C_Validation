class EEPROM:
    def __init__(self,size=256):
        self.mem=bytearray(size);self.pointer=0
    def write(self,data):
        if not data:return
        self.pointer=data[0]%len(self.mem)
        for b in data[1:]:
            self.mem[self.pointer]=b;self.pointer=(self.pointer+1)%len(self.mem)
    def read(self,n):
        out=[]
        for _ in range(n):
            out.append(self.mem[self.pointer]);self.pointer=(self.pointer+1)%len(self.mem)
        return bytes(out)
class Bus:
    def __init__(self):self.devices={}
    def attach(self,address,device):
        if not 0<=address<1024 or address in self.devices:raise ValueError("address")
        self.devices[address]=device
    def combined(self,address,write,read_count):
        if address not in self.devices:raise LookupError("NACK")
        d=self.devices[address];d.write(write);return d.read(read_count)
