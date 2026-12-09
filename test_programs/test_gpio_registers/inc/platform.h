/* -----------------------------------------------------------------------------
* Project Name   : Architectures of Processor Systems (APS) lab work
* Organization   : National Research University of Electronic Technology (MIET)
* Department     : Institute of Microdevices and Control Systems
* Author(s)      : Andrei Solodovnikov
* Email(s)       : hepoh@org.miet.ru

See https://github.com/MPSU/APS/blob/master/LICENSE file for licensing details.
* ------------------------------------------------------------------------------
*/
#pragma once
#include <stdint.h>

#ifdef __cplusplus
#define CAST(type, addr) reinterpret_cast<type>(addr)
#else
#define CAST(type, addr) (type)(addr)
#endif

/*
  При включенных уровнях оптимизации, компилятор может следить за тем,
  присваиваем ли мы что-то переменной, и если нет — считать что это не переменная
  а константа и выкинуть её из программы.
  Ключевое слово volatile сообщает компилятору, что значение данного объекта
  может быть изменено извне. Например (как это происходит в нашем случае),
  значение может меняться контроллером периферийного устройства.
*/

struct SW_HANDLE
{
  volatile const uint32_t value;
};

struct LED_HANDLE
{
  volatile       uint32_t value;
  volatile       uint32_t mode;
  volatile const uint32_t __unused__[7];
  volatile       uint32_t rst;
};

struct PS2_HANDLE
{
  volatile const uint32_t scan_code;
  volatile const uint32_t unread_data;
  volatile const uint32_t __unused__[7];
  volatile       uint32_t rst;
};

struct HEX_HANDLE
{
  volatile uint32_t hex0;
  volatile uint32_t hex1;
  volatile uint32_t hex2;
  volatile uint32_t hex3;
  volatile uint32_t hex4;
  volatile uint32_t hex5;
  volatile uint32_t hex6;
  volatile uint32_t hex7;
  volatile uint32_t bitmask;
  volatile uint32_t rst;
};

struct RX_HANDLE
{
  volatile const uint32_t data;
  volatile const uint32_t unread_data;
  volatile const uint32_t busy;
  volatile       uint32_t baudrate;
  volatile       uint32_t parity_bit;
  volatile       uint32_t stop_bit;
  volatile const uint32_t __unused__[3];
  volatile       uint32_t rst;
};

struct TX_HANDLE
{
  volatile       uint32_t data;
  volatile const uint32_t __unused1__[1];
  volatile const uint32_t busy;
  volatile       uint32_t baudrate;
  volatile       uint32_t parity_bit;
  volatile       uint32_t stop_bit;
  volatile const uint32_t __unused2__[3];
  volatile       uint32_t rst;
};

struct VGA_HANDLE
{
  volatile uint8_t *const char_map;
  volatile uint8_t *const color_map;
  volatile uint8_t *const tiff_map;
};

struct TIMER_HANDLE
{
  volatile const uint32_t system_counter_low_bits;
  volatile const uint32_t system_counter_high_bits;
  volatile       uint32_t delay_low_bits;
  volatile       uint32_t delay_high_bits;
  volatile       uint32_t mode;
  volatile       uint32_t repeat_counter;
  volatile const uint32_t __unused2__[3];
  volatile       uint32_t rst;
};

struct GPIO_HANDLE
{
     volatile       uint32_t PADDIR_00_31;
     volatile       uint32_t GPIOEN_00_31;
     volatile const uint32_t PADIN_00_31;
     volatile       uint32_t PADOUT_00_31;
     volatile       uint32_t PADOUTSET_00_31;
     volatile       uint32_t PADOUTCLR_00_31;
     volatile       uint32_t INTEN_00_31;
     volatile       uint32_t INTTYPE_00_15;
     volatile       uint32_t INTTYPE_16_31;
     volatile const uint32_t INTSTATUS_00_31;
     volatile       uint32_t PADCFG_00_07;
     volatile       uint32_t PADCFG_08_15;
     volatile       uint32_t PADCFG_16_23;
     volatile       uint32_t PADCFG_24_31;

     volatile       uint32_t PADDIR_32_63;
     volatile       uint32_t GPIOEN_32_63;
     volatile const uint32_t PADIN_32_63;
     volatile       uint32_t PADOUT_32_63;
     volatile       uint32_t PADOUTSET_32_63;
     volatile       uint32_t PADOUTCLR_32_63;
     volatile       uint32_t INTEN_32_63;
     volatile       uint32_t INTTYPE_32_47;
     volatile       uint32_t INTTYPE_48_63;
     volatile const uint32_t INTSTATUS_32_63;
     volatile       uint32_t PADCFG_32_39;
     volatile       uint32_t PADCFG_40_47;
     volatile       uint32_t PADCFG_48_55;
     volatile       uint32_t PADCFG_56_63;
};

struct SUPER_COLLIDER_HANDLE
{
  volatile const uint32_t         ready;
  volatile       uint32_t         start;
  volatile const uint32_t         status;
  volatile       uint32_t         emergency_switch;
  volatile        uint8_t *const  mem;
};
