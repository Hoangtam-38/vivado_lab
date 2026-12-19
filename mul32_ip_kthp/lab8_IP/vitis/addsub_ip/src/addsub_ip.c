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
#include "addsub_ip.h"
#include "led_ip.h"

#define ADDSUB_BASE XPAR_ADDSUB_IP_0_S00_AXI_BASEADDR
#define LED_BASE    XPAR_LED_IP_0_S00_AXI_BASEADDR
#define UART_BASE   XPAR_AXI_UARTLITE_0_BASEADDR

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

char uart_read_op(void) {
    u8 ch;
    while (1) {
        ch = XUartLite_RecvByte(UART_BASE);
        if (ch == '+' || ch == '-') {
            XUartLite_SendByte(UART_BASE, ch);
            xil_printf("\r\n");
            return (char)ch;
        }
    }
}

int main() {
    init_platform();
    int32_t a, b, ket_qua;
    char op;

    xil_printf("\r\n=== KIEM TRA IP CONG/TRU 32-BIT + HIEN THI LED ===\r\n");

    while (1) {
        xil_printf("\r\nNhap so A: ");
        a = uart_read_int();

        xil_printf("Nhap so B: ");
        b = uart_read_int();

        xil_printf("Chon phep toan (+ hoac -): ");
        op = uart_read_op();

        ADDSUB_IP_mWriteReg(ADDSUB_BASE, 0, (u32)a);
        ADDSUB_IP_mWriteReg(ADDSUB_BASE, 4, (u32)b);
        ADDSUB_IP_mWriteReg(ADDSUB_BASE, 8, (op == '+') ? 0 : 1);

        ket_qua = (int32_t)ADDSUB_IP_mReadReg(ADDSUB_BASE, 12);

        // Xuat 8 bit thap cua ket qua ra day LED tren board Arty A7-35T
        // Xuat 4 bit thap (0..15) cua ket qua ra 4 LED don (LD4-LD7)
        LED_IP_mWriteReg(LED_BASE, 0, (u32)(ket_qua & 0x0F));

        xil_printf(">> Ket qua: %d %c %d = %d (LED 4-bit = 0x%X)\r\n",
                   a, op, b, ket_qua, (u8)(ket_qua & 0x0F));
    }

    cleanup_platform();
    return 0;
}
