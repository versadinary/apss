#include "main.h"
#define PINS_AMNT 7

volatile uint32_t gpio_interruption_status;

extern struct GPIO_HANDLE *const gpio_ptr;
extern struct LED_HANDLE *const led_ptr;

void int_handler()
{
    gpio_interruption_status = gpio_ptr->INTSTATUS_00_31;
}

uint32_t GPIO_pins[PINS_AMNT] = {1, 3, 5, 6, 7, 9, 11};

void gpio_init_pins()
{
    for (int i = 0; i < PINS_AMNT; i++)
    {
        GPIO_pin_cfg gpio_cfg = {0};
        gpio_cfg.pin = GPIO_pins[i];
        gpio_cfg.direction = INPUT;
        gpio_cfg.enabled = CLK_ENABLED;
        gpio_cfg.interruption_enabled = 1;
        gpio_cfg.interruption_type = RISING;

        hal_gpio_init_pin(&gpio_cfg);
    }
}



void delay()
{
    for (volatile int i = 0; i < 250; i++);
}

void main(void)
{
    gpio_init_pins();

    while (1)
    {
        led_ptr->value = gpio_interruption_status;
    }
}
