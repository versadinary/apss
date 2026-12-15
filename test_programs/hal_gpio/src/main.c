#include "main.h"

volatile uint32_t gpio_interruption_status;

extern struct GPIO_HANDLE *const gpio_ptr;
extern struct LED_HANDLE *const led_ptr;

void int_handler()
{
    gpio_interruption_status = gpio_ptr->INTSTATUS_00_31;
}

void gpio_init_pin5()
{
    GPIO_pin_cfg gpio_cfg5 = {0};
    gpio_cfg5.pin = 5;
    gpio_cfg5.direction = INPUT;
    gpio_cfg5.enabled = CLK_ENABLED;
    gpio_cfg5.interruption_enabled = 1;
    gpio_cfg5.interruption_type = RISING;

    HAL_GPIO_init_pin(&gpio_cfg5);
}

void delay()
{
     for (volatile int i = 0; i < 500; i++);
}

void main(void)
{
    gpio_init_pin5();

    while (1)
    {
        led_ptr->value = gpio_interruption_status;

    }
}
