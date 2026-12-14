#include "hal_gpio.h"

extern struct GPIO_HANDLE *const gpio_ptr;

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

uint32_t get_bit_status(uint32_t bit)
{

}

void HAL_GPIO_init_pin(GPIO_pin_cfg *pin_cfg)
{
  uint32_t pin = pin_cfg->pin;
  // configuring the direction
  if (pin_cfg->direction == OUTPUT)
  {
    gpio_ptr->PADDIR_00_31 |= (1U << pin);
  }
  else
  {
    uint32_t pin_dir;
    pin_dir = gpio_ptr->PADDIR_00_31 & (1U << pin)
  }

  // configuring the clk enable
  if (enabled)
  {
    gpio_ptr->GPIOEN_00_31 |= (1U << pin);
  }
  else 
  {
    uint32_t pin_clk;
    pin_clk = gpio_ptr->GPIOEN_00_31 & (1U << pin);
    if (pin_clk)
    {
      gpio_ptr->GPIOEN_00_31 ^= (1U << pin);
    }
  }

  // interruptions config
  if ()
  gpio_ptr->INTEN_00_31 = 
  

  
}

void HAL_GPIO_reset_pin(uint32_t pin);

void HAL_GPIO_reset_controller();

void HAL_GPIO_data_out_set(uint32_t value);

void HAL_GPIO_set_pin(uint32_t pin);

void HAL_GPIO_clear_pin(uint32_t pin);

PIN_STATE HAL_GPIO_read_pin(uint32_t pin);


