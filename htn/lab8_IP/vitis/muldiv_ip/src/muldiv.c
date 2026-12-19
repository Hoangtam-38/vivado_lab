/******************************************************************************
*
* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
*
* Permission is hereby granted, free of charge, to any person obtaining a copy
* of this software and associated documentation files (the "Software"), to deal
* in the Software without restriction, including without limitation the rights
* to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
* copies of the Software, and to permit persons to whom the Software is
* furnished to do so, subject to the following conditions:
*
* The above copyright notice and this permission notice shall be included in
* all copies or substantial portions of the Software.
*
* Use of the Software is limited solely to applications:
* (a) running on a Xilinx device, or
* (b) that interact with a Xilinx device through a bus or interconnect.
*
* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
* IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
* FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
* XILINX  BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
* WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF
* OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
* SOFTWARE.
*
* Except as contained in this notice, the name of the Xilinx shall not be used
* in advertising or otherwise to promote the sale, use or other dealings in
* this Software without prior written authorization from Xilinx.
*
******************************************************************************/

/*
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */

#include <stdio.h>
#include <stdlib.h>
#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xuartlite_l.h"
#include "muldiv_ip.h"
#include "led_ip.h"

#define MULDIV_BASE XPAR_MULDIV_IP_0_S00_AXI_BASEADDR
#define LED_BASE    XPAR_LED_IP_0_S00_AXI_BASEADDR
#define UART_BASE   XPAR_AXI_UARTLITE_0_BASEADDR

/* Doc so nguyen 32-bit co dau tu UART Terminal */
int32_t uart_read_int(void) {
    char buf[16];
    int idx = 0;
    u8 ch;
    while (1) {
        ch = XUartLite_RecvByte(UART_BASE);
        if (ch == '\r' || ch == '\n') {
            if (idx > 0) {
                buf[idx] = '\0';
                xil_printf("\r\n");
                return (int32_t)strtol(buf, NULL, 10);
            }
        } else if ((ch == 8 || ch == 127) && idx > 0) {
            idx--;
            xil_printf("\b \b");
        } else if (((ch >= '0' && ch <= '9') || (ch == '-' && idx == 0)) && idx < 14) {
            buf[idx++] = (char)ch;
            XUartLite_SendByte(UART_BASE, ch);
        }
    }
}

/* Doc ky tu phep toan (* hoac /) tu UART Terminal */
char uart_read_op(void) {
    u8 ch;
    while (1) {
        ch = XUartLite_RecvByte(UART_BASE);
        if (ch == '*' || ch == '/') {
            XUartLite_SendByte(UART_BASE, ch);
            xil_printf("\r\n");
            return (char)ch;
        }
    }
}

int main() {
    init_platform();
    int32_t a, b;
    char op;

    xil_printf("\r\n=== KIEM TRA IP NHAN/CHIA 32-BIT (6 THANH GHI) + LED 4-BIT ===\r\n");

    while (1) {
        xil_printf("\r\nNhap so A: ");
        a = uart_read_int();

        xil_printf("Nhap so B: ");
        b = uart_read_int();

        xil_printf("Chon phep toan (* hoac /): ");
        op = uart_read_op();

        /* Ghi du lieu vao 3 thanh ghi dieu khien:
           - Offset 0  (slv_reg0): Toan hang A
           - Offset 4  (slv_reg1): Toan hang B
           - Offset 8  (slv_reg2): Che do (0 = Nhan, 1 = Chia) */
        MULDIV_IP_mWriteReg(MULDIV_BASE, 0, (u32)a);
        MULDIV_IP_mWriteReg(MULDIV_BASE, 4, (u32)b);
        MULDIV_IP_mWriteReg(MULDIV_BASE, 8, (op == '*') ? 0 : 1);

        if (op == '*') {
            /* Doc ket qua tich 64-bit:
               - Offset 12 (slv_reg3): 32-bit thap
               - Offset 16 (slv_reg4): 32-bit cao */
            u32 low      = MULDIV_IP_mReadReg(MULDIV_BASE, 12);
            int32_t high = (int32_t)MULDIV_IP_mReadReg(MULDIV_BASE, 16);

            /* Xuat 4 bit thap ra 4 LED don (LD4 - LD7) */
            LED_IP_mWriteReg(LED_BASE, 0, low & 0x0F);

            /* In dang Hex 64-bit day du va dang thap phan 32-bit */
            xil_printf(">> Tich 64-bit: %d * %d = 0x%08X_%08X (Thap phan 32-bit thap = %d, LED = 0x%X)\r\n",
                       a, b, (u32)high, low, (int32_t)low, (u8)(low & 0x0F));
        } else {
            /* Kiem tra co loi chia cho 0 tai Offset 20 (slv_reg5) */
            u32 err = MULDIV_IP_mReadReg(MULDIV_BASE, 20);
            if (err & 0x1) {
                LED_IP_mWriteReg(LED_BASE, 0, 0x0F); // Bat sang ca 4 LED bao loi
                xil_printf(">> LOI: Phat hien chia cho 0 (DIV_ZERO = 1)!\r\n");
            } else {
                /* Doc ket qua phep chia:
                   - Offset 12 (slv_reg3): Thuong (A / B)
                   - Offset 16 (slv_reg4): So du (A rem B) */
                int32_t thuong = (int32_t)MULDIV_IP_mReadReg(MULDIV_BASE, 12);
                int32_t du     = (int32_t)MULDIV_IP_mReadReg(MULDIV_BASE, 16);

                LED_IP_mWriteReg(LED_BASE, 0, (u32)(thuong & 0x0F));
                xil_printf(">> Ket qua chia: %d / %d = %d (Du = %d, LED = 0x%X)\r\n",
                           a, b, thuong, du, (u8)(thuong & 0x0F));
            }
        }
    }

    cleanup_platform();
    return 0;
}
