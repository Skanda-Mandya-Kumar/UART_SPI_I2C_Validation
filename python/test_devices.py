import unittest
from i2c_device import EEPROM,Bus
from faults import uart_flip,i2c_arbitration,stretch_timeout
from uart import encode,decode
class Devices(unittest.TestCase):
    def test_combined(self):
        b=Bus();b.attach(80,EEPROM());b.combined(80,[4,42,43],0);self.assertEqual(b.combined(80,[4],2),bytes([42,43]))
        with self.assertRaises(LookupError):b.combined(81,[],1)
    def test_faults(self):
        self.assertTrue(decode(uart_flip(encode(65,"even"),3),"even")[1]["parity"])
        self.assertTrue(i2c_arbitration([1,0],[0,0]));self.assertTrue(stretch_timeout(10,10))
