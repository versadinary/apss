// Hydra HAL: GPIO
// 32 GPIO pins 
// can be configured as output or input 
// clocking can be enabled or disabled 
// input data can be read
// output data can be read and set (writing a value to this register overwrite other)
// output set and reset (1 - set or reset, 0 - doesnt change anything) (doesnt overwrite data)
// enable/disable interrupts for each individual port 
// interrupt type for each port: falling, rising, rising & falling or RFU
// interruption line is 1 until register is read
#pragma once 
#include <stdint.h>
#include "hal_sys.h"

typedef struct
{
  uint32_t pin;
  uint32_t direction;
  uint32_t enabled;
  uint32_t pull;
  uint32_t drive;
  uint32_t interruption_enabled;
  uint32_t interruption_type;
} GPIO_pin_cfg;

typedef enum { INPUT = 0, OUTPUT = 1 } GPIO_DIRECTIONS; 

typedef enum { CLK_ENABLED=0, CLK_DISABLED=1 } GPIO_CLK_STATUS; 

typedef enum { FALLING=0, RISING=1, BOTH=2, RFU=3 } GPIO_INTERRUPTION_TYPE; 

typedef enum { CLEAR=0, SET=1 } PIN_STATE;

uint32_t get_bit_status(volatile const uint32_t *vector, uint32_t position);

void change_bit32(volatile uint32_t *vector, uint32_t position, uint8_t set_status);

void HAL_GPIO_init_pin(GPIO_pin_cfg *pin_cfg);

void HAL_GPIO_reset_pin(uint32_t pin);

void HAL_GPIO_reset_controller();

void HAL_GPIO_data_out_set(uint32_t value);

void HAL_GPIO_set_pin(uint32_t pin);

void HAL_GPIO_clear_pin(uint32_t pin);

PIN_STATE HAL_GPIO_read_pin(uint32_t pin);


