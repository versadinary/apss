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
    uint32_t read_data_gpio;
    for (int i = 0; i < 32; i++)
    {
        uint32_t mask = 1;
        gpio_ptr->GPIOEN_00_31 |= (mask << i);
    }

    delay();
    
    read_data_gpio = gpio_ptr->GPIOEN_00_31;

}
