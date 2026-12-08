#include "platform.h"
#include <stdint.h>

uint32_t read_data;

void int_handler() 
{
    
}

void delay(int cycles)
{
    for (volatile int i = 0; i < cycles; i++);
}

int main()
{ 

    hex_ptr->hex0 = 0x01;
    delay(1000);
    read_data = hex_ptr->hex0;
    delay(1000);

    hex_ptr->hex1 = 0xff;
    delay(1000);
    read_data = hex_ptr->hex1;
    delay(1000);

    delay(5000);

}
