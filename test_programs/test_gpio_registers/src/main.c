#include "main.h"

extern struct GPIO_HANDLE *const gpio_ptr;

void int_handler()
{

}

void delay()
{
     for (volatile int i = 0; i < 500; i++);
}

void main(void)
{
     uint32_t gpiopad_read_data;
     for (int i = 0; i < 32; i++)
     {
          uint32_t mask = 1;
          gpio_ptr->GPIOEN_00_31 |= (mask << i);
     }

     delay();
     gpiopad_read_data = gpio_ptr->GPIOEN_00_31;
     gpiopad_read_data = gpio_ptr->PADDIR_00_31;
     delay();
}
