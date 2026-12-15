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
        GPIO_pin_cfg gpio_cfg5 = {0};
        gpio_cfg5.pin = GPIO_pins[i];
        gpio_cfg5.direction = OUTPUT;
        gpio_cfg5.enabled = CLK_ENABLED;
        gpio_cfg5.interruption_enabled = 0;

        hal_gpio_init_pin(&gpio_cfg5);
    }
}

void delay()
{
    for (volatile int i = 0; i < 250; i++);
}

void main(void)
{
    gpio_init_pins();
    PIN_STATE read_gpio_pin;

    while (1)
    {
        for (int i = 0; i < PINS_AMNT; i++)
        {
            hal_gpio_toggle_pin(GPIO_pins[i]);
        }
        delay();
    }
}
