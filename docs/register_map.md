# MMIO register map
32-bit aligned accesses, byte offsets, synchronous write strobes and combinational reads. Host must supply address decoding and bus handshake.
| Offset | Access | Meaning |
|---|---|---|
| 04 | R | UART busy bit 0, transient framing error bit 1 |
| 08 | W | UART transmit byte when idle |
| 0c | R | Last valid UART byte |
| 44 | R | SPI busy |
| 48 | W | SPI transmit byte when idle |
| 4c | R | Last SPI receive byte |
| 84 | R | I2C busy, NACK, timeout, arbitration lost bits 0–3 |
| 88 | W | I2C payload and start |
| 90 | RW | I2C 7-bit address |
| c0 | RW | IRQ mask |
| c4 | R/W1C | Sticky events: UART busy write, RX, framing, SPI done, I2C done, I2C error bits 0–5 |
No FIFO integration yet. Last-byte registers can be overwritten. Clock dividers are elaboration parameters. Driver polling limits are iteration counts, not wall-clock deadlines.
