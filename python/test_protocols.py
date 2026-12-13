import unittest
from uart import encode,decode
from spi import transfer
from i2c import write,resolve,rise_time
class Protocols(unittest.TestCase):
    def test_uart(self):
        for x in range(256):
            for p in (None,"even","odd"):
                b=encode(x,p);self.assertEqual(decode(b,p),(x,{"framing":False,"parity":False}))
    def test_faults(self):
        b=encode(65,"even");b[2]^=1;self.assertTrue(decode(b,"even")[1]["parity"]);b[-1]=0;self.assertTrue(decode(b,"even")[1]["framing"])
    def test_spi(self):
        for m in range(4):
            e=transfer(165,60,m);self.assertEqual(sum(x["sample"] for x in e),8);self.assertEqual([x["mosi"] for x in e if x["sample"]],[1,0,1,0,0,1,0,1])
    def test_i2c(self):
        self.assertEqual(write(80,[42],[False,True]),[("START",None),("BYTE",160),("NACK",None),("STOP",None)])
        self.assertEqual(resolve(False,True),0);self.assertAlmostEqual(rise_time(4700,100e-12),398.231e-9)
