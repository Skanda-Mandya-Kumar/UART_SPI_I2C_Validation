# Validation matrix
| Scenario | Current test status |
|---|---|
| UART byte/parity roundtrip | Python directed exhaustive bytes |
| UART flipped bit and stop bit | Python fault checks |
| UART RTL loopback | One directed frame |
| SPI four modes | Python/C++ edge model checks |
| SPI RTL loopback | Mode 0 only |
| I2C missing target | RTL NACK test |
| I2C open-drain resolution | Python model |
| I2C ACK success, stretch, arbitration | RTL tests pending |
| FIFO overflow and reset | Tests pending |
| Electrical timing | Physical measurements pending |
Tests are provided, not evidence of execution. RTL and software models are not yet linked by a co-simulation scoreboard.
