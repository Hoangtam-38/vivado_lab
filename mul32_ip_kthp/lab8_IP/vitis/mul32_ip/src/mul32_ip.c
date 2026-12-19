#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"
#include "xgpio.h"
#include "sleep.h"
#include "xparameters.h"

/* Dia chi co so cua mul32_ip_0 */
#ifndef XPAR_MUL32_IP_0_S00_AXI_BASEADDR
#define MUL32_BASEADDR  XPAR_MUL32_IP_0_BASEADDR
#else
#define MUL32_BASEADDR  XPAR_MUL32_IP_0_S00_AXI_BASEADDR
#endif

/* ID cua AXI GPIO 0 (led_4bits) va AXI GPIO 1 (rgb_led + push_buttons_4bits) */
#ifndef XPAR_AXI_GPIO_0_DEVICE_ID
#define LED_GPIO_DEV_ID XPAR_GPIO_0_DEVICE_ID
#else
#define LED_GPIO_DEV_ID XPAR_AXI_GPIO_0_DEVICE_ID
#endif

#ifndef XPAR_AXI_GPIO_1_DEVICE_ID
#define BTN_GPIO_DEV_ID XPAR_GPIO_1_DEVICE_ID
#else
#define BTN_GPIO_DEV_ID XPAR_AXI_GPIO_1_DEVICE_ID
#endif

#define LED_CHANNEL     1   // axi_gpio_0 GPIO  -> led_4bits
#define BTN_CHANNEL     2   // axi_gpio_1 GPIO2 -> push_buttons_4bits

/* Offset 6 thanh ghi cua mul32_ip */
#define REG_A_OFFSET        0x00U
#define REG_B_OFFSET        0x04U
#define REG_CTRL_OFFSET     0x08U
#define REG_PROD_LO_OFFSET  0x0CU
#define REG_PROD_HI_OFFSET  0x10U
#define REG_STATUS_OFFSET   0x14U

static XGpio led_gpio;
static XGpio btn_gpio;

/* Doc mot dong ky tu tu UART Terminal (cho toi khi nhan Enter) */
static void read_line(char *buf, int max_len)
{
    int i = 0;
    char c;
    while (i < max_len - 1) {
        c = inbyte();
        if (c == '\r' || c == '\n') {
            xil_printf("\r\n");
            break;
        } else if (c == '\b' || c == 0x7F) {
            if (i > 0) {
                i--;
                xil_printf("\b \b");
            }
        } else {
            buf[i++] = c;
            outbyte(c);
        }
    }
    buf[i] = '\0';
}

/* In 32 bit nhi phan, cach 4 bit mot khoang trang */
static void print_bin32(uint32_t val)
{
    for (int i = 31; i >= 0; i--) {
        outbyte(((val >> i) & 1U) ? '1' : '0');
        if (i % 4 == 0 && i != 0) {
            outbyte(' ');
        }
    }
}

/* Goi loi phan cung mul32_ip thuc hien phep nhan 32x32 -> 64 bit */
static int mul32_hw(uint32_t a, uint32_t b, uint32_t *hi, uint32_t *lo)
{
    uint32_t status = 0;
    uint32_t timeout = 100000;

    Xil_Out32(MUL32_BASEADDR + REG_A_OFFSET, a);
    Xil_Out32(MUL32_BASEADDR + REG_B_OFFSET, b);

    Xil_Out32(MUL32_BASEADDR + REG_CTRL_OFFSET, 0x0U);
    Xil_Out32(MUL32_BASEADDR + REG_CTRL_OFFSET, 0x1U);

    do {
        status = Xil_In32(MUL32_BASEADDR + REG_STATUS_OFFSET);
        if (--timeout == 0) {
            Xil_Out32(MUL32_BASEADDR + REG_CTRL_OFFSET, 0x0U);
            return -1;
        }
    } while ((status & 0x1U) == 0U);

    *lo = Xil_In32(MUL32_BASEADDR + REG_PROD_LO_OFFSET);
    *hi = Xil_In32(MUL32_BASEADDR + REG_PROD_HI_OFFSET);
    Xil_Out32(MUL32_BASEADDR + REG_CTRL_OFFSET, 0x0U);

    return 0;
}

/* Lay ra 4 bit (nibble) thu page (0..15) tu tich 64-bit */
static u32 get_nibble(uint32_t hi, uint32_t lo, int page)
{
    if (page < 8) {
        return (u32)((lo >> (page * 4)) & 0x0FU);
    } else {
        return (u32)((hi >> ((page - 8) * 4)) & 0x0FU);
    }
}

static void show_led_page(uint32_t hi, uint32_t lo, int page)
{
    u32 nib = get_nibble(hi, lo, page);
    int bit_lo = page * 4;
    int bit_hi = bit_lo + 3;

    XGpio_DiscreteWrite(&led_gpio, LED_CHANNEL, nib);
    xil_printf("  [Trang %2d/15] P[%2d:%2d] = 0x%X (LED: %d%d%d%d)\r\n",
               page, bit_hi, bit_lo, nib,
               (nib >> 3) & 1,
               (nib >> 2) & 1,
               (nib >> 1) & 1,
               (nib >> 0) & 1);
}

int main()
{
    char buf[32];
    uint32_t a, b, hw_hi, hw_lo;
    uint64_t hw_prod, exp_prod;
    int status, page;
    u32 btn, prev_btn;

    init_platform();

    // Khoi tao 4 LED don (axi_gpio_0, kenh 1)
    status = XGpio_Initialize(&led_gpio, LED_GPIO_DEV_ID);
    if (status != XST_SUCCESS) {
        xil_printf("[ERROR] Khoi tao LED GPIO that bai!\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&led_gpio, LED_CHANNEL, 0x0); // Output
    XGpio_DiscreteWrite(&led_gpio, LED_CHANNEL, 0x0);

    // Khoi tao 4 nut nhan (axi_gpio_1, kenh 2)
    status = XGpio_Initialize(&btn_gpio, BTN_GPIO_DEV_ID);
    if (status != XST_SUCCESS) {
        xil_printf("[ERROR] Khoi tao BTN GPIO that bai!\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&btn_gpio, BTN_CHANNEL, 0xF); // Input

    xil_printf("\r\n=== KIEM TRA MUL32_IP (LAT CUM 4 BIT TREN LED) ===\r\n");
    xil_printf("MUL32_BASEADDR = 0x%08X\r\n", MUL32_BASEADDR);
    xil_printf("Dieu khien nut nhan:\r\n");
    xil_printf("  BTN0: Len 4 bit cao hon  |  BTN1: Xuong 4 bit thap hon\r\n");
    xil_printf("  BTN2: Ve P[3:0] (trang 0)|  BTN3: Nhap so A, B moi\r\n");

    while (1) {
        xil_printf("\r\nNhap so A (32-bit): ");
        read_line(buf, sizeof(buf));
        a = (uint32_t)strtoul(buf, NULL, 0);

        xil_printf("Nhap so B (32-bit): ");
        read_line(buf, sizeof(buf));
        b = (uint32_t)strtoul(buf, NULL, 0);

        if (mul32_hw(a, b, &hw_hi, &hw_lo) != 0) {
            xil_printf("[FAIL] TIMEOUT cho co DONE!\r\n");
            XGpio_DiscreteWrite(&led_gpio, LED_CHANNEL, 0x0);
            continue;
        }

        hw_prod  = ((uint64_t)hw_hi << 32) | (uint64_t)hw_lo;
        exp_prod = (uint64_t)a * (uint64_t)b;

        xil_printf("Ket qua HW   : 0x%08X%08X\r\n", hw_hi, hw_lo);
        xil_printf("Nhi phan 64b : ");
        print_bin32(hw_hi);
        xil_printf(" | ");
        print_bin32(hw_lo);
        xil_printf("\r\nDanh gia     : %s\r\n", (hw_prod == exp_prod) ? "[PASS]" : "[FAIL]");

        // Bat dau hien thi tu trang 0 (P[3:0])
        page = 0;
        prev_btn = 0;
        xil_printf("Dang xem tren 4 LED (bam BTN0/BTN1/BTN2 de lat, BTN3 de nhap lai):\r\n");
        show_led_page(hw_hi, hw_lo, page);

        // Vong lap cho bam nut de lat tung cum 4 bit
        while (1) {
            btn = XGpio_DiscreteRead(&btn_gpio, BTN_CHANNEL) & 0x0FU;

            // Bat suon len cua nut nhan (tranh giu nut bi nhay lien tuc)
            if (btn != 0 && prev_btn == 0) {
                usleep(20000); // Chong doi phim 20 ms
                btn = XGpio_DiscreteRead(&btn_gpio, BTN_CHANNEL) & 0x0FU;

                if (btn & 0x01U) {          // BTN0: len 4 bit cao hon
                    if (page < 15) page++;
                    else page = 0;
                    show_led_page(hw_hi, hw_lo, page);
                } else if (btn & 0x02U) {   // BTN1: xuong 4 bit thap hon
                    if (page > 0) page--;
                    else page = 15;
                    show_led_page(hw_hi, hw_lo, page);
                } else if (btn & 0x04U) {   // BTN2: ve trang 0 (P[3:0])
                    page = 0;
                    show_led_page(hw_hi, hw_lo, page);
                } else if (btn & 0x08U) {   // BTN3: nhap cap so moi
                    break;
                }
            }
            prev_btn = btn;
            usleep(10000);
        }
    }

    cleanup_platform();
    return 0;
}
