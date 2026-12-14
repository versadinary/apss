// Hydra HAL: GPIO
// 32 GPIO pins 
// can be configured as output or input 
// clocking can be enabled or disabled 
// input data can be read
// output data can be read and set (writing a value to this register overwrite other)
// output set and reset (1 - set or reset, 0 - doesnt change anything) (doesnt overwrite data)
// enable/disable interrupts for each individual port 
// interrupt type for each port: falling, rising, rising & falling or RFU
// after interrupt happened it sets interrupt_o line high, after INTSTATUS is read interrupt clears 

#include <stdint.h>
#include "hal_sys.h"
#include "platform.h



