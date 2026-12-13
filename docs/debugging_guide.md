# Debugging serial links
Start with a reproducible transaction and known-good configuration. Verify common ground, compatible logic levels and pin mapping before connecting probes. Use a high-impedance probe and short ground connection; never attach a grounded scope clip to a non-ground node.
## UART
Check idle high, bit period (1/baud), start and stop bits, LSB-first data and parity. A logic analyzer decodes bytes; a scope reveals ringing, noise, amplitude and edge quality. Baud mismatch may corrupt data without always setting a framing flag.
## SPI
Check CS polarity, clock idle level, sampling edge, bit order and number of edges. Measure data setup/hold relative to the receiving edge. Verify only the selected peripheral drives MISO.
## I2C
Check both lines idle high, START/STOP, address plus R/W, ninth-clock ACK, and clock stretching. A missing ACK can indicate wrong address, reset, power or wiring. Measure 30–70% rise time: approximately 0.8473 R C for a simple RC bus. Select pull-ups within sink-current and rise-time limits from the device specifications. Never actively drive high on an open-drain bus.
