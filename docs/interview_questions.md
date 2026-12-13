# Interview preparation
1. Why does UART need no shared clock? How does the receiver recover bit timing?
2. Draw 0x41 in 8N1 and calculate the bit period at 115200 baud.
3. Why synchronize RX? Why does synchronization not eliminate metastability entirely?
4. What causes framing errors? Can a wrong byte have valid framing?
5. Compare parity with CRC and explain undetected even-numbered bit flips.
6. Explain CPOL and CPHA for all four SPI modes.
7. Why does SPI need chip select? What happens if two targets drive MISO?
8. How do setup and hold violations appear on a scope?
9. Why is I2C open drain? Explain pull-up sizing and rise time.
10. Who drives ACK on the ninth clock? Explain final read NACK.
11. Compare clock stretching and arbitration loss.
12. Explain repeated START for a register read.
13. How would you debug SDA stuck low without bypassing electrical limits?
14. Compare polling, interrupts and DMA.
15. How would you validate reset during a transaction?
