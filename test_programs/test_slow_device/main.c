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

int main()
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
    
    delay(1000);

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
