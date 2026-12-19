/******************************************************************************
* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
* SPDX-License-Identifier: MIT
******************************************************************************/

/*
 * main.c: Kiem tra va dieu khien Custom IP PWM_IP1 (2 kenh, 4 thanh ghi AXI4-Lite)
 * Board: Digilent Arty A7-35T | MicroBlaze ~83.33 MHz | UARTLite 9600 baud
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"
#include "xparameters.h"
#include "xuartlite_l.h"
#include "xgpio.h"
#include "sleep.h"

#define PWM_BASE        XPAR_PWM_IP1_0_S00_AXI_BASEADDR
#define UART_BASE       XPAR_AXI_UARTLITE_0_BASEADDR
#define GPIO0_DEV       XPAR_AXI_GPIO_0_DEVICE_ID
#define GPIO0_CHAN      1U

/* Offset 4 thanh ghi 32-bit cua PWM_IP1_0 */
#define REG_PWM0_PERIOD 0x00U
#define REG_PWM0_DUTY   0x04U
#define REG_PWM1_PERIOD 0x08U
#define REG_PWM1_DUTY   0x0CU

#define TEST_PERIOD     0x00014585U   /* ~83333 chu ky (~1 kHz @ 83.33 MHz) */

static uint32_t uart_read_u32(void) {
    char buf[20];
    int idx = 0;
    u8 ch;

    while (1) {
        ch = XUartLite_RecvByte(UART_BASE);
        if (ch == '\r' || ch == '\n') {
            if (idx > 0) {
                buf[idx] = '\0';
                xil_printf("\r\n");
                return (uint32_t)strtoul(buf, NULL, 0);
            }
        } else if ((ch == 8 || ch == 127) && idx > 0) {
            idx--;
            xil_printf("\b \b");
        } else if (((ch >= '0' && ch <= '9') ||
                    (ch >= 'a' && ch <= 'f') ||
                    (ch >= 'A' && ch <= 'F') ||
                    ch == 'x' || ch == 'X') && idx < 18) {
            buf[idx++] = (char)ch;
            XUartLite_SendByte(UART_BASE, ch);
        }
    }
}

static char uart_read_ch(void) {
    u8 ch;

    while (1) {
        ch = XUartLite_RecvByte(UART_BASE);
        if (ch == '0' || ch == '1') {
            XUartLite_SendByte(UART_BASE, ch);
            xil_printf("\r\n");
            return (char)ch;
        }
    }
}

static int pwm_write_verify(uint32_t off_period, uint32_t off_duty,
                            uint32_t period, uint32_t duty,
                            uint32_t *rd_period, uint32_t *rd_duty) {
    Xil_Out32(PWM_BASE + off_period, period);
    Xil_Out32(PWM_BASE + off_duty,   duty);

    *rd_period = Xil_In32(PWM_BASE + off_period);
    *rd_duty   = Xil_In32(PWM_BASE + off_duty);

    return ((*rd_period == period) && (*rd_duty == duty)) ? 0 : -1;
}

static void run_hw_selftest(XGpio *gpio0, int gpio_ok) {
    const uint32_t ratios_num[5] = {0U, 1U, 2U, 3U, 4U}; /* 0, 25, 50, 75, 100% */
    uint32_t rd_p = 0U, rd_d = 0U;
    int errors = 0;

    xil_printf("\r\n[1] Chay tu kiem tra thanh ghi & muc duty (PWM_0, PWM_1)...\r\n");

    for (int ch = 0; ch < 2; ch++) {
        uint32_t off_p = (ch == 0) ? REG_PWM0_PERIOD : REG_PWM1_PERIOD;
        uint32_t off_d = (ch == 0) ? REG_PWM0_DUTY   : REG_PWM1_DUTY;

        for (int i = 0; i < 5; i++) {
            uint32_t duty = (TEST_PERIOD * ratios_num[i]) / 4U;
            int ok = pwm_write_verify(off_p, off_d, TEST_PERIOD, duty, &rd_p, &rd_d);

            if (gpio_ok) {
                XGpio_DiscreteWrite(gpio0, GPIO0_CHAN, (u32)((((uint32_t)ch) << 3) | (ratios_num[i] & 0x7U)));
            }

            xil_printf("  PWM_%d | %2u%% | P=0x%08X D=0x%08X | %s\r\n",
                       ch, (unsigned)(ratios_num[i] * 25U), rd_p, rd_d,
                       (ok == 0) ? "PASS" : "FAIL");
            if (ok != 0) {
                errors++;
            }
            usleep(250000);
        }
    }

    xil_printf("Tong ket self-test: %s (loi = %d)\r\n",
               (errors == 0) ? "PASS" : "FAIL", errors);

    /* Thiet lap trang thai mac dinh ban dau */
    pwm_write_verify(REG_PWM0_PERIOD, REG_PWM0_DUTY, 0x00200000U, 0x00100000U, &rd_p, &rd_d);
    pwm_write_verify(REG_PWM1_PERIOD, REG_PWM1_DUTY, 0x00200000U, 0x00080000U, &rd_p, &rd_d);
}

int main(void) {
    init_platform();

    XGpio gpio0;
    int gpio_ok = 0;

    if (XGpio_Initialize(&gpio0, GPIO0_DEV) == XST_SUCCESS) {
        XGpio_SetDataDirection(&gpio0, GPIO0_CHAN, 0x00000000U);
        XGpio_DiscreteWrite(&gpio0, GPIO0_CHAN, 0x0U);
        gpio_ok = 1;
    }

    xil_printf("\r\n=== TEST KHOI PHAN CUNG PWM_IP1 (2 KENH AXI4-LITE) ===\r\n");
    xil_printf("PWM_BASE = 0x%08X | UART_BASE = 0x%08X\r\n",
               (u32)PWM_BASE, (u32)UART_BASE);

    run_hw_selftest(&gpio0, gpio_ok);

    xil_printf("\r\n[2] Che do dieu khien thu cong qua UART (dec hoac 0x...)\r\n");
    while (1) {
        char ch;
        uint32_t period, duty, rd_p = 0U, rd_d = 0U;
        int status;

        xil_printf("\r\nChon kenh PWM (0 hoac 1): ");
        ch = uart_read_ch();

        xil_printf("Nhap PERIOD (32-bit): ");
        period = uart_read_u32();

        xil_printf("Nhap DUTY   (32-bit): ");
        duty = uart_read_u32();

        if (ch == '0') {
            status = pwm_write_verify(REG_PWM0_PERIOD, REG_PWM0_DUTY, period, duty, &rd_p, &rd_d);
        } else {
            status = pwm_write_verify(REG_PWM1_PERIOD, REG_PWM1_DUTY, period, duty, &rd_p, &rd_d);
        }

        if (gpio_ok) {
            XGpio_DiscreteWrite(&gpio0, GPIO0_CHAN, (u32)(rd_d & 0x0FU));
        }

        xil_printf(">> PWM_%c: PERIOD=0x%08X (%u), DUTY=0x%08X (%u), GPIO0=0x%X [%s]\r\n",
                   ch, rd_p, rd_p, rd_d, rd_d, (u8)(rd_d & 0x0FU),
                   (status == 0) ? "OK" : "MISMATCH");
    }

    cleanup_platform();
    return 0;
}
