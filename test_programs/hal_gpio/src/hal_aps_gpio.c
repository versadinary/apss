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

void hal_gpio_init_pin(GPIO_pin_cfg *pin_cfg)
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

void hal_gpio_reset_pin(uint32_t pin)
{
    GPIO_pin_cfg reset_config = {0};
    reset_config.pin = pin;
    hal_gpio_init_pin(&reset_config);
}

void hal_gpio_reset_controller()
{
    gpio_ptr->PADDIR_00_31 = 0;
    gpio_ptr->GPIOEN_00_31 = 0;
    gpio_ptr->PADOUT_00_31 = 0;
    gpio_ptr->PADOUTSET_00_31 = 0;
    gpio_ptr->PADOUTCLR_00_31 = 0;
    gpio_ptr->INTEN_00_31 = 0;
    gpio_ptr->INTTYPE_00_15 = 0;
    gpio_ptr->INTTYPE_16_31 = 0;
    gpio_ptr->PADCFG_00_07 = 0;
    gpio_ptr->PADCFG_08_15 = 0;
    gpio_ptr->PADCFG_16_23 = 0;
    gpio_ptr->PADCFG_24_31 = 0;
    
    gpio_ptr->PADDIR_32_63 = 0;
    gpio_ptr->GPIOEN_32_63 = 0;
    gpio_ptr->PADOUT_32_63 = 0;
    gpio_ptr->PADOUTSET_32_63 = 0;
    gpio_ptr->PADOUTCLR_32_63 = 0;
    gpio_ptr->INTEN_32_63 = 0;
    gpio_ptr->INTTYPE_32_47 = 0;
    gpio_ptr->INTTYPE_48_63 = 0;
    gpio_ptr->PADCFG_32_39 = 0;
    gpio_ptr->PADCFG_40_47 = 0;
    gpio_ptr->PADCFG_48_55 = 0;
    gpio_ptr->PADCFG_56_63 = 0;
}

void hal_gpio_output_set(uint32_t value)
{
    gpio_ptr->PADOUT_00_31 = value;
}

uint32_t hal_gpio_read_output_pins()
{
    uint32_t pins_value;
    pins_value = gpio_ptr->PADOUT_00_31;
    return pins_value;
}

PIN_STATE hal_gpio_read_output_pin(uint32_t pin)
{
    uint32_t value;
    value = get_bit_status(&(gpio_ptr->PADOUT_00_31), pin);
    return value ? SET : CLEAR;

}

void hal_gpio_set_pin(uint32_t pin)
{
    gpio_ptr->PADOUTSET_00_31 = (1U << pin);
}

void hal_gpio_clear_pin(uint32_t pin)
{
    gpio_ptr->PADOUTCLR_00_31 = (1U << pin);

}

uint32_t hal_gpio_read_input_pins()
{
    uint32_t values; 
    values = gpio_ptr->PADIN_00_31;
    return values;
}

PIN_STATE hal_gpio_read_input_pin(uint32_t pin)
{
    uint32_t value;
    value = get_bit_status(&(gpio_ptr->PADIN_00_31), pin);
    return value ? SET : CLEAR;
}

void hal_gpio_write_pin(uint32_t pin, PIN_STATE state)
{
    if (state == CLEAR)
    {
        hal_gpio_clear_pin(pin);
    }
    else if (state == SET)
    {
        hal_gpio_set_pin(pin);
    }
}

void hal_gpio_toggle_pin(uint32_t pin)
{
    if (hal_gpio_read_output_pin(pin) == SET)
    {
        hal_gpio_write_pin(pin, CLEAR);
    }
    else 
    {
        hal_gpio_write_pin(pin, SET);
    }
}

uint32_t read_interruption_status()
{
    uint32_t register_data;
    register_data = gpio_ptr->INTSTATUS_00_31;
    return register_data;
}

uint32_t read_interruption_status_pin(uint32_t pin)
{
    uint32_t value;
    value = get_bit_status(&(gpio_ptr->INTSTATUS_00_31), pin);
    value = value >> pin;
    return value;
}