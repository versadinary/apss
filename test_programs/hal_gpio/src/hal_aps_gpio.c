#include "hal_aps_gpio.h"
#include "aps_platform.h"

extern struct GPIO_HANDLE *const gpio_ptr;

uint32_t get_bit_status(volatile const uint32_t *vector, uint32_t position)
{
    uint32_t status;
    status = (*vector) & (1U << position);
    return status;
}

void change_bit32(volatile uint32_t *vector, uint32_t position, uint8_t set_status)
{
    if (set_status != 0)
    {
        *vector = (*vector) | (1U << position);
    }
    else
    {
        uint32_t bit_status;
        bit_status = get_bit_status(vector, position);
        if (bit_status)
        {
            *vector = (*vector) ^ (1U << position);
        }
    }
}

void HAL_GPIO_init_pin(GPIO_pin_cfg *pin_cfg)
{
    // configuring the pin direction field
    if (pin_cfg->direction == OUTPUT)
    {
        change_bit32(&(gpio_ptr->PADDIR_00_31), pin_cfg->pin, 1U);
    }
    else if (pin_cfg->direction == INPUT)
    {
        change_bit32(&(gpio_ptr->PADDIR_00_31), pin_cfg->pin, 0U);
    }

    // configuring the clk enable field
    if (pin_cfg->enabled == CLK_ENABLED)
    {
        change_bit32(&(gpio_ptr->GPIOEN_00_31), pin_cfg->pin, 1U);
    }
    else if (pin_cfg->enabled == CLK_DISABLED)
    {
        change_bit32(&(gpio_ptr->GPIOEN_00_31), pin_cfg->pin, 0U);
    }

    // interruptions enable field config
    if (pin_cfg->interruption_enabled == 1)
    {
        change_bit32(&(gpio_ptr->INTEN_00_31), pin_cfg->pin, 1U);
    }
    else if (pin_cfg->interruption_enabled == 0)
    {
        change_bit32(&(gpio_ptr->INTEN_00_31), pin_cfg->pin, 0U);
    }

    // if interruptions are enabled, set its type
    if (pin_cfg->interruption_enabled)
    {
        if (pin_cfg->pin < 16)
        {
            switch (pin_cfg->interruption_type)
            {
            case FALLING:
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin) + 1, 0);
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin), 0);
                break;
            case RISING:
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin) + 1, 0);
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin), 1);
                break;
            case BOTH:
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin) + 1, 1);
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin), 0);
                break;
            case RFU:
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin) + 1, 1);
                change_bit32(&(gpio_ptr->INTTYPE_00_15), 2 * (pin_cfg->pin), 1);
                break;
            }
        }
        else if (pin_cfg->pin >= 16 && pin_cfg->pin <= 31)
        {
            switch (pin_cfg->interruption_type)
            {
            case FALLING:
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin) + 1, 0);
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin), 0);
                break;
            case RISING:
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin) + 1, 0);
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin), 1);
                break;
            case BOTH:
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin) + 1, 1);
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin), 0);
                break;
            case RFU:
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin) + 1, 1);
                change_bit32(&(gpio_ptr->INTTYPE_16_31), 2 * (pin_cfg->pin), 1);
                break;
            }
        }
    }
}

void HAL_GPIO_reset_pin(uint32_t pin);

void HAL_GPIO_reset_controller();

void HAL_GPIO_data_out_set(uint32_t value);

void HAL_GPIO_set_pin(uint32_t pin);

void HAL_GPIO_clear_pin(uint32_t pin);

PIN_STATE HAL_GPIO_read_pin(uint32_t pin);
