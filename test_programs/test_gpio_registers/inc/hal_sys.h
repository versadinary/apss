// Hydra HAL: system services every platform must provide.
//
// Tests include only hal/include/*.h. Each platform implements them in
// firmware/hal/<platform>/ (see docs/adding-interface.md, "porting").
#ifndef HAL_SYS_H
#define HAL_SYS_H

#include <stdint.h>

#define HAL_OK        0
#define HAL_ENOTSUP  (-1)  // the platform/peripheral does not support the request
#define HAL_ETIMEOUT (-2)
#define HAL_EIO      (-3)  // the hardware did not behave as programmed

// One-time platform initialisation, called by the startup code before main()
void hal_sys_init(void);

// Publishes the 16-bit test status word where the bench can observe it
// independently of the interface under test (APS: the LED register, i.e. the
// led_o pins). Encoding: see common/hydra_test.h.
void hal_sys_status(uint16_t status);

// Busy-waits for roughly n iterations of a tight loop (not calibrated:
// timeouts in tests are hang protection, not timing checks)
void hal_sys_spin(uint32_t n);

// Called by the startup code on an unexpected trap; must not return
void hal_sys_trap(uint32_t mcause, uint32_t mepc) __attribute__((noreturn));

#endif

