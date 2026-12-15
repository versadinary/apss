#include "main.h"

void int_handler()
{

}

void gpio_init_pin5()
{
    GPIO_pin_cfg gpio_cfg5 = {0};
    gpio_cfg5.pin = 5;
    gpio_cfg5.direction = OUTPUT;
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


}
