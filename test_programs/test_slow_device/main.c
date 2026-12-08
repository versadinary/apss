#include "platform.h"
#include <stdint.h>
#define TEST_BASE_ADDR 0x10000000

struct TEST_CNTRL_HANDLE 
{
    volatile uint32_t REG0;
    volatile uint32_t REG1;
    volatile uint32_t REG2;
    volatile uint32_t REG3;
    volatile uint32_t REG4;
    volatile uint32_t REG5;
    volatile uint32_t REG6;
    volatile uint32_t REG7;
};
struct TEST_CNTRL_HANDLE *const test_ptr = (struct TEST_CNTRL_HANDLE *const)TEST_BASE_ADDR;

uint32_t read_data;

void int_handler() 
{
    
}

void delay(int cycles)
{
    for (volatile int i = 0; i < cycles; i++);
}

void sequential_write_delay()
{
    test_ptr->REG0 = 0x12;
    delay(250);
    test_ptr->REG1 = 0x34;
    delay(250);
    test_ptr->REG2 = 0x56;
    delay(250);
    test_ptr->REG3 = 0x78;
    delay(250);
    test_ptr->REG4 = 0x9a;
    delay(250);
    test_ptr->REG5 = 0xbc;
    delay(250);
    test_ptr->REG6 = 0xde;
    delay(250);
    test_ptr->REG7 = 0xff;
}

void sequential_read_delay()
{
    read_data = test_ptr->REG0;   
    delay(250);
    read_data = test_ptr->REG1;   
    delay(250);
    read_data = test_ptr->REG2;   
    delay(250);
    read_data = test_ptr->REG3;   
    delay(250);
    read_data = test_ptr->REG4;   
    delay(250);
    read_data = test_ptr->REG5;   
    delay(250);
    read_data = test_ptr->REG6;   
    delay(250);
    read_data = test_ptr->REG7;
    delay(250);
}

void sequential_write_nodelay()
{
    test_ptr->REG0 = 0x12;
    test_ptr->REG1 = 0x34;
    test_ptr->REG2 = 0x56;
    test_ptr->REG3 = 0x78;
    test_ptr->REG4 = 0x9a;
    test_ptr->REG5 = 0xbc;
    test_ptr->REG6 = 0xde;
    test_ptr->REG7 = 0xff;
}

void sequential_read_nodelay()
{
    read_data = test_ptr->REG0;   
    read_data = test_ptr->REG1;   
    read_data = test_ptr->REG2;   
    read_data = test_ptr->REG3;   
    read_data = test_ptr->REG4;   
    read_data = test_ptr->REG5;   
    read_data = test_ptr->REG6;   
    read_data = test_ptr->REG7;
}

int main()
{ 
    sequential_write_nodelay();   
    delay(1000);
    sequential_read_nodelay();
}
