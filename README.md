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
