#ifndef SERIAL_H
#define SERIAL_H
#include <stdint.h>
#include <stddef.h>
static inline uint32_t serial_read(uintptr_t base,unsigned off){return *(volatile uint32_t *)(base+off);}
static inline void serial_write(uintptr_t base,unsigned off,uint32_t v){*(volatile uint32_t *)(base+off)=v;}
static inline int serial_wait_idle(uintptr_t base,unsigned status,unsigned limit){while(limit--)if(!(serial_read(base,status)&1))return 0;return -1;}
static inline int uart_send(uintptr_t b,uint8_t v,unsigned limit){if(serial_wait_idle(b,4,limit))return -1;serial_write(b,8,v);return serial_wait_idle(b,4,limit);}
static inline int spi_exchange(uintptr_t b,uint8_t v,uint8_t *out,unsigned limit){if(serial_wait_idle(b,0x44,limit))return -1;serial_write(b,0x48,v);if(serial_wait_idle(b,0x44,limit))return -1;*out=serial_read(b,0x4c);return 0;}
static inline int i2c_send(uintptr_t b,uint8_t address,uint8_t v,unsigned limit){if(address>127||serial_wait_idle(b,0x84,limit))return -1;serial_write(b,0x90,address);serial_write(b,0x88,v);if(serial_wait_idle(b,0x84,limit))return -1;return (serial_read(b,0x84)&14)?-2:0;}
#endif
