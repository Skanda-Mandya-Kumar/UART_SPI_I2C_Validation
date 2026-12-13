# UART, SPI and I2C Validation Framework
## Motivation
While working with FPGA UART readback and embedded peripherals, I wanted to understand what happens below a driver API: how bits move across wires, how timing errors corrupt transactions, and how a validation engineer isolates the root cause.
## Problem statement
A successful register write does not guarantee a successful physical transaction. Clock phase, framing, acknowledgments and electrical behavior must be checked independently. This project builds small RTL controllers and executable reference models to study those boundaries.
## Architecture
```mermaid
flowchart LR
 H[Host stimulus] --> U[UART RTL]
 H --> S[SPI RTL]
 H --> I[I2C RTL]
 U --> M[Protocol monitors]
 S --> M
 I --> M
 R[Reference models] --> C[Scoreboard]
 M --> C
 C --> V[Validation report]
```
Educational baseline; not yet a complete peripheral subsystem.

## Implemented scope
| Protocol | RTL | Reference models |
|---|---|---|
| UART | 8N1 TX/RX, integer bit divider, center sampling | 8-bit framing, parity, stop bits |
| SPI | 8-bit master, MSB first, static CPOL/CPHA | Four modes, Python variable width and bit order |
| I2C | 7-bit addressed single-byte write, open drain, NACK, timeout, arbitration check | Address and ACK transaction abstraction, RC rise time |
Common FIFO is standalone. A baseline MMIO wrapper and polling firmware are available; CPU bus integration is pending.
## Timing fundamentals
UART bit time = 1/baud. At 115200 baud, one bit takes about 8.68 us and an 8N1 frame takes 86.8 us. With a 100 MHz clock, an integer divider of 868 approximates this baud rate. The receiver samples near bit centers; it is not a majority-vote oversampling implementation.
SPI clock frequency = system clock / (2*DIV). CPOL defines idle level; CPHA selects first or second edge for sampling. Mode 0 samples rising, mode 1 falling, mode 2 falling, mode 3 rising.
I2C uses low or high-impedance drivers, external pull-ups and a ninth ACK clock. The RTL is a simplified write-only FSM, not a timing-certified Standard/Fast-mode controller. Rise time for a lumped RC bus is approximately 0.8473*R*C (30–70%).
## Reproduce
Requires Python 3.10+, CMake, C++17 and Icarus Verilog.
```sh
git clone https://github.com/Skanda-Mandya-Kumar/UART_SPI_I2C_Validation.git
cd UART_SPI_I2C_Validation
python3 -m unittest discover -s python -v
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
iverilog -g2012 -s tb_uart -o /tmp/u rtl/common/sync_bit.sv rtl/uart/*.sv verification/testbenches/tb_uart.sv
vvp /tmp/u
iverilog -g2012 -s tb_spi -o /tmp/s rtl/spi/*.sv verification/testbenches/tb_spi.sv
vvp /tmp/s
iverilog -g2012 -s tb_i2c -o /tmp/i rtl/i2c/*.sv verification/testbenches/tb_i2c.sv
vvp /tmp/i
```
## Study and validation
- [Validation matrix](docs/validation_plan.md)
- [Practical debugging](docs/debugging_guide.md)
- [Interview questions](docs/interview_questions.md)
## Limitations and next steps
RTL simulations and C++/Python tests have not yet been independently verified. I2C data setup timing, synchronized inputs, successful target ACK, stretch and arbitration require further implementation/verification. SPI mode-zero loopback is not independent peripheral verification. Reference models are standalone, not connected to RTL scoreboards. No physical FPGA testing, pin constraints, MMIO, firmware, DMA, interrupts, or protocol compliance claims. Planned extensions include I2C reads/repeated START, UART parity and FIFOs, SPI independent target models, randomized verification and PicoRV32 integration.

## Extended subsystem
The serial_mmio module connects baseline UART, SPI and I2C controllers to a simple synchronous host register interface and sticky interrupt status. See [register map](docs/register_map.md) and firmware/serial.h. Standalone extended UART TX supports parity and stop bits; SPI word controller supports configurable width and multiple chip selects. Python EEPROM models combined transactions at transaction level, not wire timing. Additional tests cover FIFO, interrupts and four SPI loopback modes. Full I2C read RTL, independent peripheral scoreboards, FPGA integration and verified execution remain pending.
