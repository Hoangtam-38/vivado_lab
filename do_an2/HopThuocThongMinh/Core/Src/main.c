/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Smart Pill Dispenser - STM32F103C8T6 (4 Servos, 2 Slots/Box,
  *                   Menu, Refill & EEPROM Alarm Storage)
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include <stdio.h>
#include "i2c-lcd.h"
/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */
typedef struct {
    uint8_t seconds;
    uint8_t minutes;
    uint8_t hour;
    uint8_t dayofweek;
    uint8_t dayofmonth;
    uint8_t month;
    uint8_t year;
} TIME;

typedef struct {
    uint8_t hour;
    uint8_t minute;
    uint8_t is_active;
    uint8_t is_triggered;
    uint8_t pending;
} Alarm_t;

typedef enum {
    STATE_WAITING = 0,
    STATE_REMINDING,
    STATE_TAKING,
    STATE_CONFIRMED,
    STATE_MISSED
} SystemState_t;
/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */
#define DS3231_ADDRESS          0xD0U
#define EEPROM_ADDR_PRIMARY     0xAEU
#define EEPROM_ADDR_ALT         0xA0U

// Moi ngan 2 khung gio
#define ALARM_SLOT_COUNT        2U
// Moi lan bam NEXT tang 1 phut (doi thanh 10U neu can)
#define MINUTE_STEP             1U

// Thoi gian reo moi luot: 10s test; doi thanh 180000UL (3 phut) khi chay that
#define REMIND_TIMEOUT_MS       10000UL
// Thoi gian mo nap cho lay thuoc truoc khi tu dong dong (20s)
#define AUTO_CLOSE_TIMEOUT_MS   20000UL
#define DEBOUNCE_DELAY_MS       40UL

#define EEPROM_PAGE_SIZE        32U
#define EEPROM_PTR_ADDR         0x0000U   /* 0x0000-0x0003: Ma 0xA5 0x5A + con tro log (4 byte) */
#define EEPROM_ALARM_ADDR       0x0004U   /* 0x0004-0x001E: Ma 0xB6 0x6B + 8 khung gio + checksum */
#define EEPROM_ALARM_MAGIC_0    0xB6U
#define EEPROM_ALARM_MAGIC_1    0x6BU
#define EEPROM_ALARM_SIZE       27U       /* 2 + (4 * 2 * 3) + 1 = 27 byte (trong trang 0) */
#define EEPROM_LOG_START        0x0020U   /* Bat dau ghi log tu trang thu 2 */
#define EEPROM_LOG_END          0x0FE0U   /* Gioi han vung nho log AT24C32 */

// Tinh chinh 2 thong so nay (500 - 2500) cho khop thuc te
// 500U ~ 0 ; 1500U ~ 90 ; 2500U ~ 180
// Neu thu muc 2.MO HET 4 NGAN ma thay bi nguoc chieu thi doi cho 1000U va 2300U
#define SERVO_CLOSE_PULSE       1050U     /* Vi tri dong khit nap */
#define SERVO_OPEN_PULSE        1900U     /* Vi tri day mo nap */

#define LOG_STATUS_MISSED       0U
#define LOG_STATUS_CONFIRMED    1U
#define LOG_STATUS_AUTO_CLOSED  2U

#define BTN_SET                 0U        /* PA0 */
#define BTN_NEXT                1U        /* PA1 */
#define BTN_OK                  2U        /* PA2 */
/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/
I2C_HandleTypeDef hi2c1;

TIM_HandleTypeDef htim3;

/* USER CODE BEGIN PV */
static TIME rtc_time;
static char lcd_buffer[17];

/* Ten thuoc khong dau (toi da 16 ky tu cho LCD1602) */
static const char * const box_names[4] = {
    "VITAMIN",
    "THUOC BO",
    "THUOC DA DAY",
    "CANXI"
};

// 4 ngan, moi ngan 2 khung gio mac dinh (Sang / Toi)
// Cau truc moi ngan: { gio, phut, bat(1)/tat(0), 0U, 0U }
static Alarm_t alarms[4][ALARM_SLOT_COUNT] = {
    { { 7U,  0U, 1U, 0U, 0U}, {20U,  0U, 1U, 0U, 0U} },  /* Ngan 1: 7h va 20h     */
    { { 8U,  0U, 1U, 0U, 0U}, {19U,  0U, 1U, 0U, 0U} },  /* Ngan 2: 8h va 19h     */
    { { 7U, 30U, 1U, 0U, 0U}, {19U, 30U, 1U, 0U, 0U} },  /* Ngan 3: 7h30 va 19h30 */
    { { 9U,  0U, 1U, 0U, 0U}, {21U,  0U, 1U, 0U, 0U} }   /* Ngan 4: 9h va 21h     */
};

static SystemState_t sys_state = STATE_WAITING;
static uint8_t ui_mode = 0U;          /* 0: Chinh, 1: Menu, 2..6: Cai dat, 7: Xem lich su, 8: Refill */
static uint8_t selected_box = 0U;     /* 0..3 */
static uint8_t selected_slot = 0U;    /* 0: Khung 1, 1: Khung 2 */
static int8_t active_alarm_box = -1;
static int8_t active_alarm_slot = -1;

static uint32_t state_timer = 0U;
static uint16_t eeprom_log_addr = EEPROM_LOG_START;
static uint8_t eeprom_i2c_addr = EEPROM_ADDR_PRIMARY;
static uint8_t eeprom_ok = 0U;
static uint8_t taking_confirmed = 0U;
static uint8_t remind_retry_count = 0U;   /* 0: lan reo 1, 1: lan reo 2 (lan cuoi) */

static GPIO_PinState btn_prev_state[3] = {GPIO_PIN_SET, GPIO_PIN_SET, GPIO_PIN_SET};
static uint32_t btn_last_time[3] = {0UL, 0UL, 0UL};
static uint8_t btn_pressed[3] = {0U, 0U, 0U};
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
static void MX_GPIO_Init(void);
static void MX_I2C1_Init(void);
static void MX_TIM3_Init(void);
/* USER CODE BEGIN PFP */
void HAL_TIM_MspPostInit(TIM_HandleTypeDef *htim);
static uint8_t DecToBcd(uint8_t value);
static uint8_t BcdToDec(uint8_t value);
static void Update_Buttons(void);
static HAL_StatusTypeDef Get_Time(void);
static HAL_StatusTypeDef Set_Time(uint8_t sec, uint8_t min, uint8_t hour,
                                  uint8_t dow, uint8_t dom,
                                  uint8_t month, uint8_t year);
static HAL_StatusTypeDef EEPROM_Write_Safe(uint16_t address,
                                           uint8_t *data, uint16_t length);
static void Load_Alarms_From_EEPROM(void);
static void Save_Alarms_To_EEPROM(void);
static void Init_And_Load_EEPROM(void);
static void Save_Log_To_EEPROM(uint8_t box_id, uint8_t status_code);
static void Show_Box_History_On_LCD(uint8_t box_index);
static void Control_Compartment(uint8_t box_index, uint8_t open);
static void Set_All_Compartments(uint8_t open);
static void LCD_PrintLine(uint8_t row, const char *message);
static uint8_t Get_Next_Alarm(uint8_t *next_box, uint8_t *next_slot);
static void Handle_UI_Waiting(void);
static void Check_Alarms(void);
static void Process_State_Machine(void);
/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

static uint8_t DecToBcd(uint8_t value)
{
    return (uint8_t)(((value / 10U) << 4) | (value % 10U));
}

static uint8_t BcdToDec(uint8_t value)
{
    return (uint8_t)(((value >> 4) * 10U) + (value & 0x0FU));
}

/* Quet 3 nut nhan khong gay treo vong lap (Non-blocking Falling Edge) */
static void Update_Buttons(void)
{
    uint16_t pins[3] = {GPIO_PIN_0, GPIO_PIN_1, GPIO_PIN_2};
    GPIO_PinState curr_state;
    uint32_t now = HAL_GetTick();
    uint8_t i;

    for (i = 0U; i < 3U; i++) {
        btn_pressed[i] = 0U;
        curr_state = HAL_GPIO_ReadPin(GPIOA, pins[i]);

        if (curr_state != btn_prev_state[i]) {
            if ((now - btn_last_time[i]) >= DEBOUNCE_DELAY_MS) {
                btn_last_time[i] = now;
                if ((btn_prev_state[i] == GPIO_PIN_SET) &&
                    (curr_state == GPIO_PIN_RESET)) {
                    btn_pressed[i] = 1U;
                }
                btn_prev_state[i] = curr_state;
            }
        }
    }
}

/* Doc DS3231: Ho tro ca dinh dang 12 gio (AM/PM) va 24 gio */
static HAL_StatusTypeDef Get_Time(void)
{
    uint8_t data[7];
    uint8_t hour_reg;
    uint8_t hour12;
    uint8_t is_pm;
    HAL_StatusTypeDef status;

    status = HAL_I2C_Mem_Read(&hi2c1, DS3231_ADDRESS,
                              0x00U, I2C_MEMADD_SIZE_8BIT,
                              data, 7U, 150U);

    if (status != HAL_OK) {
        return status;
    }

    rtc_time.seconds = BcdToDec(data[0] & 0x7FU);
    rtc_time.minutes = BcdToDec(data[1] & 0x7FU);

    hour_reg = data[2];
    if ((hour_reg & 0x40U) != 0U) {
        hour12 = BcdToDec(hour_reg & 0x1FU);
        is_pm  = (uint8_t)((hour_reg & 0x20U) != 0U);
        if (hour12 == 12U) {
            rtc_time.hour = is_pm ? 12U : 0U;
        } else {
            rtc_time.hour = (uint8_t)(hour12 + (is_pm ? 12U : 0U));
        }
    } else {
        rtc_time.hour = BcdToDec(hour_reg & 0x3FU);
    }

    rtc_time.dayofweek  = BcdToDec(data[3] & 0x07U);
    rtc_time.dayofmonth = BcdToDec(data[4] & 0x3FU);
    rtc_time.month      = BcdToDec(data[5] & 0x1FU);
    rtc_time.year       = BcdToDec(data[6]);

    return HAL_OK;
}

static HAL_StatusTypeDef Set_Time(uint8_t sec, uint8_t min, uint8_t hour,
                                  uint8_t dow, uint8_t dom,
                                  uint8_t month, uint8_t year)
{
    uint8_t data[7];

    data[0] = DecToBcd(sec);
    data[1] = DecToBcd(min);
    data[2] = DecToBcd(hour) & 0x3FU; /* Ep che do 24 gio */
    data[3] = DecToBcd(dow);
    data[4] = DecToBcd(dom);
    data[5] = DecToBcd(month);
    data[6] = DecToBcd(year);

    return HAL_I2C_Mem_Write(&hi2c1, DS3231_ADDRESS,
                             0x00U, I2C_MEMADD_SIZE_8BIT,
                             data, 7U, 150U);
}

/* Ghi EEPROM AT24C32 co tach ranh gioi trang 32-byte */
static HAL_StatusTypeDef EEPROM_Write_Safe(uint16_t address,
                                           uint8_t *data, uint16_t length)
{
    HAL_StatusTypeDef status = HAL_OK;
    uint16_t chunk;
    uint16_t page_remaining;

    if (eeprom_ok == 0U) {
        return HAL_ERROR;
    }

    while (length > 0U) {
        page_remaining = (uint16_t)(EEPROM_PAGE_SIZE -
                                    (address % EEPROM_PAGE_SIZE));
        chunk = (length < page_remaining) ? length : page_remaining;

        status = HAL_I2C_Mem_Write(&hi2c1, eeprom_i2c_addr,
                                   address, I2C_MEMADD_SIZE_16BIT,
                                   data, chunk, 200U);
        if (status != HAL_OK) {
            return status;
        }

        HAL_Delay(6U);
        address = (uint16_t)(address + chunk);
        data   += chunk;
        length  = (uint16_t)(length - chunk);
    }

    return HAL_OK;
}

/* Doc 8 khung gio + ON/OFF tu vung 0x0004-0x001E cua trang 0 */
static void Load_Alarms_From_EEPROM(void)
{
    uint8_t buf[EEPROM_ALARM_SIZE];
    uint8_t sum = 0U;
    uint8_t i;
    uint8_t s;
    uint8_t idx = 2U;

    if (eeprom_ok == 0U) {
        return;
    }

    if (HAL_I2C_Mem_Read(&hi2c1, eeprom_i2c_addr,
                         EEPROM_ALARM_ADDR, I2C_MEMADD_SIZE_16BIT,
                         buf, EEPROM_ALARM_SIZE, 200U) != HAL_OK) {
        return;
    }

    if ((buf[0] != EEPROM_ALARM_MAGIC_0) || (buf[1] != EEPROM_ALARM_MAGIC_1)) {
        return;
    }

    for (i = 0U; i < (EEPROM_ALARM_SIZE - 1U); i++) {
        sum = (uint8_t)(sum + buf[i]);
    }
    if (sum != buf[EEPROM_ALARM_SIZE - 1U]) {
        return;
    }

    /* Kiem tra tat ca 8 khung hop le truoc khi ghi de len RAM */
    for (i = 0U; i < (4U * ALARM_SLOT_COUNT); i++) {
        if ((buf[2U + (i * 3U)] >= 24U) ||
            (buf[3U + (i * 3U)] >= 60U) ||
            (buf[4U + (i * 3U)] > 1U)) {
            return;
        }
    }

    for (i = 0U; i < 4U; i++) {
        for (s = 0U; s < ALARM_SLOT_COUNT; s++) {
            alarms[i][s].hour         = buf[idx++];
            alarms[i][s].minute       = buf[idx++];
            alarms[i][s].is_active    = buf[idx++];
            alarms[i][s].is_triggered = 0U;
            alarms[i][s].pending      = 0U;
        }
    }
}

/* Luu tron goi 8 khung gio + ON/OFF vao vung 0x0004-0x001E (1 trang duy nhat) */
static void Save_Alarms_To_EEPROM(void)
{
    uint8_t buf[EEPROM_ALARM_SIZE];
    uint8_t sum = 0U;
    uint8_t i;
    uint8_t s;
    uint8_t idx = 2U;

    if (eeprom_ok == 0U) {
        LCD_PrintLine(0U, "LOI EEPROM!");
        LCD_PrintLine(1U, "CHI LUU TAM RAM");
        HAL_Delay(1000U);
        return;
    }

    buf[0] = EEPROM_ALARM_MAGIC_0;
    buf[1] = EEPROM_ALARM_MAGIC_1;

    for (i = 0U; i < 4U; i++) {
        for (s = 0U; s < ALARM_SLOT_COUNT; s++) {
            buf[idx++] = alarms[i][s].hour;
            buf[idx++] = alarms[i][s].minute;
            buf[idx++] = alarms[i][s].is_active;
        }
    }

    for (i = 0U; i < (EEPROM_ALARM_SIZE - 1U); i++) {
        sum = (uint8_t)(sum + buf[i]);
    }
    buf[EEPROM_ALARM_SIZE - 1U] = sum;

    if (EEPROM_Write_Safe(EEPROM_ALARM_ADDR, buf, EEPROM_ALARM_SIZE) == HAL_OK) {
        LCD_PrintLine(0U, "DA LUU CAI DAT!");
        LCD_PrintLine(1U, "VAO EEPROM");
        HAL_Delay(800U);
    } else {
        LCD_PrintLine(0U, "LOI GHI CAI DAT!");
        LCD_PrintLine(1U, "KIEM TRA DAY I2C");
        HAL_Delay(1000U);
    }
}

/* Tu dong do dia chi AT24C32 (0xAE hoac 0xA0), khoi phuc con tro log va lich hen */
static void Init_And_Load_EEPROM(void)
{
    uint8_t ptr_buf[4];
    uint16_t saved_addr;

    if (HAL_I2C_IsDeviceReady(&hi2c1, EEPROM_ADDR_PRIMARY, 2U, 100U) == HAL_OK) {
        eeprom_i2c_addr = EEPROM_ADDR_PRIMARY;
        eeprom_ok = 1U;
    } else if (HAL_I2C_IsDeviceReady(&hi2c1, EEPROM_ADDR_ALT, 2U, 100U) == HAL_OK) {
        eeprom_i2c_addr = EEPROM_ADDR_ALT;
        eeprom_ok = 1U;
    } else {
        eeprom_ok = 0U;
        return;
    }

    eeprom_log_addr = EEPROM_LOG_START;

    if (HAL_I2C_Mem_Read(&hi2c1, eeprom_i2c_addr,
                         EEPROM_PTR_ADDR, I2C_MEMADD_SIZE_16BIT,
                         ptr_buf, 4U, 150U) == HAL_OK) {
        if ((ptr_buf[0] == 0xA5U) && (ptr_buf[1] == 0x5AU)) {
            saved_addr = (uint16_t)(((uint16_t)ptr_buf[2] << 8) | ptr_buf[3]);
            if ((saved_addr >= EEPROM_LOG_START) &&
                (saved_addr <= EEPROM_LOG_END)) {
                eeprom_log_addr = saved_addr;
            }
        }
    }

    Load_Alarms_From_EEPROM();
}

static void Save_Log_To_EEPROM(uint8_t box_id, uint8_t status_code)
{
    uint8_t log_data[6];
    uint8_t ptr_buf[4];

    if (eeprom_ok == 0U) {
        return;
    }

    log_data[0] = (uint8_t)(box_id + 1U);
    log_data[1] = rtc_time.hour;
    log_data[2] = rtc_time.minutes;
    log_data[3] = rtc_time.dayofmonth;
    log_data[4] = rtc_time.month;
    log_data[5] = status_code;

    if (EEPROM_Write_Safe(eeprom_log_addr, log_data, 6U) == HAL_OK) {
        eeprom_log_addr = (uint16_t)(eeprom_log_addr + 6U);
        if ((eeprom_log_addr + 6U) > EEPROM_LOG_END) {
            eeprom_log_addr = EEPROM_LOG_START;
        }

        ptr_buf[0] = 0xA5U;
        ptr_buf[1] = 0x5AU;
        ptr_buf[2] = (uint8_t)(eeprom_log_addr >> 8);
        ptr_buf[3] = (uint8_t)(eeprom_log_addr & 0xFFU);
        (void)EEPROM_Write_Safe(EEPROM_PTR_ADDR, ptr_buf, 4U);
    } else {
        LCD_PrintLine(0U, "LOI GHI EEPROM!");
        LCD_PrintLine(1U, "KIEM TRA DAY I2C");
        HAL_Delay(1000U);
    }
}

/* Tim va hien thi ban ghi moi nhat cua tung ngan (box_index: 0..3) */
static void Show_Box_History_On_LCD(uint8_t box_index)
{
    uint8_t buf[6];
    uint16_t addr;
    uint8_t found = 0U;
    const char *st_text;

    LCD_PrintLine(0U, box_names[box_index]);

    if ((eeprom_ok != 0U) && (eeprom_log_addr > EEPROM_LOG_START)) {
        addr = eeprom_log_addr;
        while (addr > EEPROM_LOG_START) {
            addr = (uint16_t)(addr - 6U);
            if (HAL_I2C_Mem_Read(&hi2c1, eeprom_i2c_addr,
                                 addr, I2C_MEMADD_SIZE_16BIT,
                                 buf, 6U, 150U) == HAL_OK) {
                if (buf[0] == (uint8_t)(box_index + 1U)) {
                    found = 1U;
                    break;
                }
            }
        }
    }

    if (found != 0U) {
        if (buf[5] == LOG_STATUS_CONFIRMED) {
            st_text = "UONG";
        } else if (buf[5] == LOG_STATUS_AUTO_CLOSED) {
            st_text = "AUTO";
        } else {
            st_text = "LO";
        }

        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       "%02u:%02u %02u/%02u %s",
                       (unsigned int)buf[1], (unsigned int)buf[2],
                       (unsigned int)buf[3], (unsigned int)buf[4], st_text);
        LCD_PrintLine(1U, lcd_buffer);
    } else {
        LCD_PrintLine(1U, "CHUA CO DU LIEU");
    }
}

static void Control_Compartment(uint8_t box_index, uint8_t open)
{
    uint16_t pulse = (open != 0U) ? SERVO_OPEN_PULSE : SERVO_CLOSE_PULSE;

    switch (box_index) {
        case 0U: __HAL_TIM_SET_COMPARE(&htim3, TIM_CHANNEL_1, pulse); break; /* PA6 */
        case 1U: __HAL_TIM_SET_COMPARE(&htim3, TIM_CHANNEL_2, pulse); break; /* PA7 */
        case 2U: __HAL_TIM_SET_COMPARE(&htim3, TIM_CHANNEL_3, pulse); break; /* PB0 */
        case 3U: __HAL_TIM_SET_COMPARE(&htim3, TIM_CHANNEL_4, pulse); break; /* PB1 */
        default: break;
    }
}

/* Mo/dong lan luot ca 4 ngan, cach nhau 500ms de chong sut ap nguon */
static void Set_All_Compartments(uint8_t open)
{
    uint8_t i;

    for (i = 0U; i < 4U; i++) {
        Control_Compartment(i, open);
        HAL_Delay(500U);
    }
}

/* Luon in du 16 ky tu de xoa sach ky tu thua ma khong can lcd_clear() gay nhay */
static void LCD_PrintLine(uint8_t row, const char *message)
{
    static char prev_line[2][17] = {{0}, {0}};
    char line[17];
    uint8_t i;
    uint8_t changed = 0U;

    if (row > 1U) {
        return;
    }

    for (i = 0U; i < 16U; i++) {
        line[i] = ' ';
    }
    line[16] = '\0';

    for (i = 0U; (i < 16U) && (message[i] != '\0'); i++) {
        line[i] = message[i];
    }

    for (i = 0U; i < 16U; i++) {
        if (line[i] != prev_line[row][i]) {
            changed = 1U;
            prev_line[row][i] = line[i];
        }
    }

    if (changed != 0U) {
        lcd_put_cur((int)row, 0);
        lcd_send_string(line);
    }
}

/* Tim ngan va khung gio gan nhat sap den han (tra ve 1 neu co, 0 neu tat het) */
static uint8_t Get_Next_Alarm(uint8_t *next_box, uint8_t *next_slot)
{
    uint16_t now_min = (uint16_t)((uint16_t)rtc_time.hour * 60U + rtc_time.minutes);
    uint16_t best_diff = 1441U;
    uint16_t alarm_min;
    uint16_t diff;
    uint8_t found = 0U;
    uint8_t i;
    uint8_t s;

    for (i = 0U; i < 4U; i++) {
        for (s = 0U; s < ALARM_SLOT_COUNT; s++) {
            if (alarms[i][s].is_active != 0U) {
                alarm_min = (uint16_t)((uint16_t)alarms[i][s].hour * 60U +
                                       alarms[i][s].minute);
                diff = (uint16_t)((alarm_min + 1440U - now_min) % 1440U);

                /* Neu trung dung phut hien tai va da reo roi thi tinh la ngay mai */
                if ((diff == 0U) &&
                    (alarms[i][s].is_triggered != 0U) &&
                    (alarms[i][s].pending == 0U)) {
                    diff = 1440U;
                }

                if (diff < best_diff) {
                    best_diff = diff;
                    *next_box = i;
                    *next_slot = s;
                    found = 1U;
                }
            }
        }
    }

    return found;
}

static void Handle_UI_Waiting(void)
{
    static uint8_t history_box = 0U;
    static uint32_t history_timer = 0U;
    static uint8_t menu_index = 0U;       /* 0: Set gio uong, 1: Mo het 4 ngan */
    static uint8_t alarm_dirty = 0U;      /* 1: Da sua gio/ON-OFF, can luu EEPROM */
    uint8_t next_box = 0U;
    uint8_t next_slot = 0U;
    const char *status_str;

    /* Che do xem lich su tung ngan (ui_mode == 7): NEXT chuyen Ngan 1 -> 2 -> 3 -> 4 -> Thoat */
    if (ui_mode == 7U) {
        if (btn_pressed[BTN_NEXT] != 0U) {
            history_box++;
            if (history_box < 4U) {
                Show_Box_History_On_LCD(history_box);
                history_timer = HAL_GetTick();
            } else {
                history_box = 0U;
                ui_mode = 0U;
            }
        } else if ((btn_pressed[BTN_OK] != 0U) ||
                   (btn_pressed[BTN_SET] != 0U) ||
                   // 10s; muon lau hon thi tang len 15000UL
                   ((HAL_GetTick() - history_timer) >= 10000UL)) {
            history_box = 0U;
            ui_mode = 0U;
        }
        return;
    }

    /* Che do nap thuoc / Refill (ui_mode == 8): Mo het 4 ngan, bam OK de dong het */
    if (ui_mode == 8U) {
        if (btn_pressed[BTN_OK] != 0U) {
            LCD_PrintLine(0U, "DANG DONG 4 NGAN");
            LCD_PrintLine(1U, "VUI LONG CHO...");
            Set_All_Compartments(0U);
            ui_mode = 0U;
        }
        return;
    }

    /* Menu chinh (ui_mode == 1): NEXT di chuyen >, OK chon, SET thoat */
    if (ui_mode == 1U) {
        if (btn_pressed[BTN_NEXT] != 0U) {
            menu_index = (uint8_t)!menu_index;
        } else if (btn_pressed[BTN_SET] != 0U) {
            ui_mode = 0U;
            return;
        } else if (btn_pressed[BTN_OK] != 0U) {
            if (menu_index == 0U) {
                selected_box = 0U;
                selected_slot = 0U;
                alarm_dirty = 0U;
                ui_mode = 2U;
            } else {
                ui_mode = 8U;
                LCD_PrintLine(0U, "DANG MO 4 NGAN..");
                LCD_PrintLine(1U, "VUI LONG CHO...");
                Set_All_Compartments(1U);
                LCD_PrintLine(0U, "CHE DO NAP THUOC");
                LCD_PrintLine(1U, "DONG HET: BAM OK");
            }
            return;
        }

        if (menu_index == 0U) {
            LCD_PrintLine(0U, ">1.SET GIO UONG");
            LCD_PrintLine(1U, " 2.MO HET 4 NGAN");
        } else {
            LCD_PrintLine(0U, " 1.SET GIO UONG");
            LCD_PrintLine(1U, ">2.MO HET 4 NGAN");
        }
        return;
    }

    /* Man hinh cho (ui_mode == 0) */
    if (ui_mode == 0U) {
        if (btn_pressed[BTN_SET] != 0U) {
            menu_index = 0U;
            ui_mode = 1U;
            LCD_PrintLine(0U, ">1.SET GIO UONG");
            LCD_PrintLine(1U, " 2.MO HET 4 NGAN");
            return;
        }

        if (btn_pressed[BTN_NEXT] != 0U) {
            history_box = 0U;
            ui_mode = 7U;
            history_timer = HAL_GetTick();
            Show_Box_History_On_LCD(history_box);
            return;
        }

        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       "Time: %02u:%02u:%02u",
                       (unsigned int)rtc_time.hour,
                       (unsigned int)rtc_time.minutes,
                       (unsigned int)rtc_time.seconds);
        LCD_PrintLine(0U, lcd_buffer);

        if (Get_Next_Alarm(&next_box, &next_slot) != 0U) {
            (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                           "TIEP: N%u %02u:%02u",
                           (unsigned int)(next_box + 1U),
                           (unsigned int)alarms[next_box][next_slot].hour,
                           (unsigned int)alarms[next_box][next_slot].minute);
        } else {
            (void)snprintf(lcd_buffer, sizeof(lcd_buffer), "TIEP: KHONG CO");
        }
        LCD_PrintLine(1U, lcd_buffer);
        return;
    }

    /* Che do cai dat gio bao thuc (ui_mode == 2..6): OK hoac SET deu chuyen buoc tiep */
    if ((btn_pressed[BTN_SET] != 0U) || (btn_pressed[BTN_OK] != 0U)) {
        ui_mode++;
        if (ui_mode > 6U) {
            alarms[selected_box][selected_slot].is_triggered = 0U;
            alarms[selected_box][selected_slot].pending = 0U;
            if (alarm_dirty != 0U) {
                Save_Alarms_To_EEPROM();
                alarm_dirty = 0U;
            }
            ui_mode = 0U;
            return;
        }
    }

    if (btn_pressed[BTN_NEXT] != 0U) {
        if (ui_mode == 2U) {
            selected_box = (uint8_t)((selected_box + 1U) % 4U);
        } else if (ui_mode == 3U) {
            selected_slot = (uint8_t)((selected_slot + 1U) % ALARM_SLOT_COUNT);
        } else if (ui_mode == 4U) {
            alarms[selected_box][selected_slot].hour =
                (uint8_t)((alarms[selected_box][selected_slot].hour + 1U) % 24U);
            alarm_dirty = 1U;
        } else if (ui_mode == 5U) {
            /* Tang phut theo buoc MINUTE_STEP (5 phut) */
            alarms[selected_box][selected_slot].minute =
                (uint8_t)(((alarms[selected_box][selected_slot].minute / MINUTE_STEP) *
                            MINUTE_STEP + MINUTE_STEP) % 60U);
            alarm_dirty = 1U;
        } else if (ui_mode == 6U) {
            alarms[selected_box][selected_slot].is_active =
                (uint8_t)!alarms[selected_box][selected_slot].is_active;
            alarms[selected_box][selected_slot].is_triggered = 0U;
            alarms[selected_box][selected_slot].pending = 0U;
            alarm_dirty = 1U;
        }
    }

    /* Dong 0 hien ten thuoc cua ngan dang cai dat */
    LCD_PrintLine(0U, box_names[selected_box]);

    status_str = alarms[selected_box][selected_slot].is_active ? "ON" : "OFF";
    if (ui_mode == 2U) {
        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       ">Chon Ngan: %u", (unsigned int)(selected_box + 1U));
    } else if (ui_mode == 3U) {
        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       ">Khung %u: %02u:%02u",
                       (unsigned int)(selected_slot + 1U),
                       (unsigned int)alarms[selected_box][selected_slot].hour,
                       (unsigned int)alarms[selected_box][selected_slot].minute);
    } else if (ui_mode == 4U) {
        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       "K%u>[%02u]:%02u %s",
                       (unsigned int)(selected_slot + 1U),
                       (unsigned int)alarms[selected_box][selected_slot].hour,
                       (unsigned int)alarms[selected_box][selected_slot].minute,
                       status_str);
    } else if (ui_mode == 5U) {
        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       "K%u %02u:[%02u] %s",
                       (unsigned int)(selected_slot + 1U),
                       (unsigned int)alarms[selected_box][selected_slot].hour,
                       (unsigned int)alarms[selected_box][selected_slot].minute,
                       status_str);
    } else {
        (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                       "K%u %02u:%02u [%s]",
                       (unsigned int)(selected_slot + 1U),
                       (unsigned int)alarms[selected_box][selected_slot].hour,
                       (unsigned int)alarms[selected_box][selected_slot].minute,
                       status_str);
    }
    LCD_PrintLine(1U, lcd_buffer);
}

/* Hang doi bao thuc: kiem tra ca 4 ngan x 2 khung gio */
static void Check_Alarms(void)
{
    uint8_t i;
    uint8_t s;

    for (i = 0U; i < 4U; i++) {
        for (s = 0U; s < ALARM_SLOT_COUNT; s++) {
            if (alarms[i][s].is_active != 0U) {
                if ((rtc_time.hour == alarms[i][s].hour) &&
                    (rtc_time.minutes == alarms[i][s].minute) &&
                    (alarms[i][s].is_triggered == 0U)) {
                    alarms[i][s].is_triggered = 1U;
                    alarms[i][s].pending = 1U;
                }

                if ((rtc_time.hour != alarms[i][s].hour) ||
                    (rtc_time.minutes != alarms[i][s].minute)) {
                    alarms[i][s].is_triggered = 0U;
                }
            }
        }
    }

    /* Chi kich chuong khi o man hinh chinh (0) hoac dang xem lich su (7) */
    if ((ui_mode == 0U) || (ui_mode == 7U)) {
        for (i = 0U; i < 4U; i++) {
            for (s = 0U; s < ALARM_SLOT_COUNT; s++) {
                if (alarms[i][s].pending != 0U) {
                    alarms[i][s].pending = 0U;
                    ui_mode = 0U;
                    active_alarm_box = (int8_t)i;
                    active_alarm_slot = (int8_t)s;
                    remind_retry_count = 0U;
                    sys_state = STATE_REMINDING;
                    state_timer = HAL_GetTick();
                    return;
                }
            }
        }
    }
}

static void Process_State_Machine(void)
{
    uint32_t now = HAL_GetTick();

    switch (sys_state) {
        case STATE_WAITING:
            Handle_UI_Waiting();
            Check_Alarms();
            break;

        case STATE_REMINDING:
            HAL_GPIO_WritePin(GPIOB, GPIO_PIN_10, GPIO_PIN_SET);   /* LED Do (PB10) sang */
            HAL_GPIO_WritePin(GPIOB, GPIO_PIN_11, GPIO_PIN_RESET); /* LED Xanh (PB11) tat */
            HAL_GPIO_WritePin(GPIOB, GPIO_PIN_12, GPIO_PIN_SET);   /* Coi (PB12) keu */

            /* Hien ten thuoc + gio + ngan */
            LCD_PrintLine(0U, box_names[active_alarm_box]);
            (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                           "%02u:%02u N%d BAM OK",
                           (unsigned int)alarms[active_alarm_box][active_alarm_slot].hour,
                           (unsigned int)alarms[active_alarm_box][active_alarm_slot].minute,
                           (int)(active_alarm_box + 1));
            LCD_PrintLine(1U, lcd_buffer);

            if (btn_pressed[BTN_OK] != 0U) {
                HAL_GPIO_WritePin(GPIOB, GPIO_PIN_12, GPIO_PIN_RESET); /* Tat Coi */
                HAL_GPIO_WritePin(GPIOB, GPIO_PIN_10, GPIO_PIN_RESET); /* Tat LED Do */
                remind_retry_count = 0U;
                Control_Compartment((uint8_t)active_alarm_box, 1U);
                taking_confirmed = 0U;
                state_timer = now;
                sys_state = STATE_TAKING;
            } else if ((now - state_timer) >= REMIND_TIMEOUT_MS) {
                HAL_GPIO_WritePin(GPIOB, GPIO_PIN_12, GPIO_PIN_RESET); /* Tat Coi */
                HAL_GPIO_WritePin(GPIOB, GPIO_PIN_10, GPIO_PIN_RESET); /* Tat LED Do */

                if (remind_retry_count == 0U) {
                    /* Bao lai them 1 lan nua truoc khi chot bo lo */
                    remind_retry_count = 1U;
                    LCD_PrintLine(0U, "CHUA XAC NHAN!");
                    LCD_PrintLine(1U, "BAO LAI LAN 2...");
                    HAL_Delay(1500U); // Nghi 1.5s truoc khi bao lai lan 2
                    state_timer = HAL_GetTick();
                } else {
                    remind_retry_count = 0U;
                    Save_Log_To_EEPROM((uint8_t)active_alarm_box, LOG_STATUS_MISSED);
                    state_timer = HAL_GetTick();
                    sys_state = STATE_MISSED;
                }
            }
            break;

        case STATE_TAKING:
            LCD_PrintLine(0U, box_names[active_alarm_box]);
            (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                           "MO N%d - BAM OK", (int)(active_alarm_box + 1));
            LCD_PrintLine(1U, lcd_buffer);

            if (btn_pressed[BTN_OK] != 0U) {
                taking_confirmed = 1U;
            } else if ((now - state_timer) >= AUTO_CLOSE_TIMEOUT_MS) {
                taking_confirmed = 0U;
            } else {
                break;
            }

            Control_Compartment((uint8_t)active_alarm_box, 0U);

            if (taking_confirmed != 0U) {
                Save_Log_To_EEPROM((uint8_t)active_alarm_box,
                                   LOG_STATUS_CONFIRMED);
            } else {
                Save_Log_To_EEPROM((uint8_t)active_alarm_box,
                                   LOG_STATUS_AUTO_CLOSED);
            }

            state_timer = now;
            sys_state = STATE_CONFIRMED;
            break;

        case STATE_CONFIRMED:
            HAL_GPIO_WritePin(GPIOB, GPIO_PIN_11, GPIO_PIN_SET);   /* Bat LED Xanh (PB11) trong 3s */
            if (taking_confirmed != 0U) {
                LCD_PrintLine(0U, "DA XAC NHAN!");
                LCD_PrintLine(1U, "CAM ON BAN");
            } else {
                LCD_PrintLine(0U, "TU DONG DONG!");
                LCD_PrintLine(1U, "CHUA XAC NHAN");
            }

            // thoi gian led xanh va hien xac nhan/ tu dong: 3s
            if ((now - state_timer) >= 3000UL) {
                HAL_GPIO_WritePin(GPIOB, GPIO_PIN_11, GPIO_PIN_RESET); /* Tat LED Xanh (PB11) */
                active_alarm_box = -1;
                active_alarm_slot = -1;
                sys_state = STATE_WAITING;
            }
            break;

        case STATE_MISSED:
            HAL_GPIO_WritePin(GPIOB,
                              GPIO_PIN_10 | GPIO_PIN_11 | GPIO_PIN_12,
                              GPIO_PIN_RESET);

            (void)snprintf(lcd_buffer, sizeof(lcd_buffer),
                           "BO LO LICH NGAN%d", (int)(active_alarm_box + 1));
            LCD_PrintLine(0U, lcd_buffer);
            LCD_PrintLine(1U, "CHO LUOT TIEP");

            // thoi gian hien thong bao bo lo: 3s
            if ((now - state_timer) >= 3000UL) {
                active_alarm_box = -1;
                active_alarm_slot = -1;
                sys_state = STATE_WAITING;
            }
            break;

        default:
            sys_state = STATE_WAITING;
            active_alarm_box = -1;
            active_alarm_slot = -1;
            break;
    }
}

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{

  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_I2C1_Init();
  MX_TIM3_Init();
  /* USER CODE BEGIN 2 */
    if (HAL_TIM_PWM_Start(&htim3, TIM_CHANNEL_1) != HAL_OK) Error_Handler();
    if (HAL_TIM_PWM_Start(&htim3, TIM_CHANNEL_2) != HAL_OK) Error_Handler();
    if (HAL_TIM_PWM_Start(&htim3, TIM_CHANNEL_3) != HAL_OK) Error_Handler();
    if (HAL_TIM_PWM_Start(&htim3, TIM_CHANNEL_4) != HAL_OK) Error_Handler();

    /* Kich lan luot tung Servo cach nhau 150ms de chong sut ap nguon */
    Set_All_Compartments(0U);

    lcd_init();
    lcd_clear();
    Init_And_Load_EEPROM();

    // Set_Time(giay, phut, gio, thu, ngay, thang, nam_2_so)
    // CN = 1, T2 = 2, ..., T6 = 6, T7 = 7
   // (void)Set_Time(20U, 27U, 13U, 3U, 22U, 12U, 26U);
  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
    while (1) {
        Update_Buttons();

        if (Get_Time() == HAL_OK) {
            Process_State_Machine();
        } else {
            HAL_GPIO_WritePin(GPIOB,
                              GPIO_PIN_10 | GPIO_PIN_11 | GPIO_PIN_12,
                              GPIO_PIN_RESET);

            LCD_PrintLine(0U, "LOI KET NOI RTC!");
            LCD_PrintLine(1U, "KIEM TRA DS3231");
        }

        HAL_Delay(20U);
    /* USER CODE END WHILE */

    /* USER CODE BEGIN 3 */
    }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSE;
  RCC_OscInitStruct.HSEState = RCC_HSE_ON;
  RCC_OscInitStruct.HSEPredivValue = RCC_HSE_PREDIV_DIV1;
  RCC_OscInitStruct.HSIState = RCC_HSI_ON;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
	RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSE;
  RCC_OscInitStruct.PLL.PLLMUL = RCC_PLL_MUL9;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV2;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_2) != HAL_OK)
  {
    Error_Handler();
  }
}

/**
  * @brief I2C1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_I2C1_Init(void)
{

  /* USER CODE BEGIN I2C1_Init 0 */

  /* USER CODE END I2C1_Init 0 */

  /* USER CODE BEGIN I2C1_Init 1 */

  /* USER CODE END I2C1_Init 1 */
  hi2c1.Instance = I2C1;
  hi2c1.Init.ClockSpeed = 100000;
  hi2c1.Init.DutyCycle = I2C_DUTYCYCLE_2;
  hi2c1.Init.OwnAddress1 = 0;
  hi2c1.Init.AddressingMode = I2C_ADDRESSINGMODE_7BIT;
  hi2c1.Init.DualAddressMode = I2C_DUALADDRESS_DISABLE;
  hi2c1.Init.OwnAddress2 = 0;
  hi2c1.Init.GeneralCallMode = I2C_GENERALCALL_DISABLE;
  hi2c1.Init.NoStretchMode = I2C_NOSTRETCH_DISABLE;
  if (HAL_I2C_Init(&hi2c1) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN I2C1_Init 2 */

  /* USER CODE END I2C1_Init 2 */

}

/**
  * @brief TIM3 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM3_Init(void)
{

  /* USER CODE BEGIN TIM3_Init 0 */

  /* USER CODE END TIM3_Init 0 */

  TIM_ClockConfigTypeDef sClockSourceConfig = {0};
  TIM_MasterConfigTypeDef sMasterConfig = {0};
  TIM_OC_InitTypeDef sConfigOC = {0};

  /* USER CODE BEGIN TIM3_Init 1 */

  /* USER CODE END TIM3_Init 1 */
  htim3.Instance = TIM3;
  htim3.Init.Prescaler = 71;
  htim3.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim3.Init.Period = 19999;
  htim3.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
  htim3.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
  if (HAL_TIM_Base_Init(&htim3) != HAL_OK)
  {
    Error_Handler();
  }
  sClockSourceConfig.ClockSource = TIM_CLOCKSOURCE_INTERNAL;
  if (HAL_TIM_ConfigClockSource(&htim3, &sClockSourceConfig) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_TIM_PWM_Init(&htim3) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_RESET;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim3, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  sConfigOC.OCMode = TIM_OCMODE_PWM1;
  sConfigOC.Pulse = 0;
  sConfigOC.OCPolarity = TIM_OCPOLARITY_HIGH;
  sConfigOC.OCFastMode = TIM_OCFAST_DISABLE;
  if (HAL_TIM_PWM_ConfigChannel(&htim3, &sConfigOC, TIM_CHANNEL_1) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_TIM_PWM_ConfigChannel(&htim3, &sConfigOC, TIM_CHANNEL_2) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_TIM_PWM_ConfigChannel(&htim3, &sConfigOC, TIM_CHANNEL_3) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_TIM_PWM_ConfigChannel(&htim3, &sConfigOC, TIM_CHANNEL_4) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM3_Init 2 */

  /* USER CODE END TIM3_Init 2 */
  HAL_TIM_MspPostInit(&htim3);

}

/**
  * @brief GPIO Initialization Function
  * @param None
  * @retval None
  */
static void MX_GPIO_Init(void)
{
  GPIO_InitTypeDef GPIO_InitStruct = {0};
  /* USER CODE BEGIN MX_GPIO_Init_1 */

  /* USER CODE END MX_GPIO_Init_1 */

  /* GPIO Ports Clock Enable */
  __HAL_RCC_GPIOC_CLK_ENABLE();
  __HAL_RCC_GPIOD_CLK_ENABLE();
  __HAL_RCC_GPIOA_CLK_ENABLE();
  __HAL_RCC_GPIOB_CLK_ENABLE();

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, GPIO_PIN_RESET);

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(GPIOB, GPIO_PIN_10|GPIO_PIN_11|GPIO_PIN_12, GPIO_PIN_RESET);

  /*Configure GPIO pin : PC13 */
  GPIO_InitStruct.Pin = GPIO_PIN_13;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(GPIOC, &GPIO_InitStruct);

  /*Configure GPIO pins : PA0 PA1 PA2 PA3 */
  GPIO_InitStruct.Pin = GPIO_PIN_0|GPIO_PIN_1|GPIO_PIN_2|GPIO_PIN_3;
  GPIO_InitStruct.Mode = GPIO_MODE_INPUT;
  GPIO_InitStruct.Pull = GPIO_PULLUP;
  HAL_GPIO_Init(GPIOA, &GPIO_InitStruct);

  /*Configure GPIO pins : PB10 PB11 PB12 */
  GPIO_InitStruct.Pin = GPIO_PIN_10|GPIO_PIN_11|GPIO_PIN_12;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);

  /*Configure GPIO pins : PB13 PB14 PB15 */
  GPIO_InitStruct.Pin = GPIO_PIN_13|GPIO_PIN_14|GPIO_PIN_15;
  GPIO_InitStruct.Mode = GPIO_MODE_INPUT;
  GPIO_InitStruct.Pull = GPIO_PULLUP;
  HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);

  /* USER CODE BEGIN MX_GPIO_Init_2 */

  /* USER CODE END MX_GPIO_Init_2 */
}

/* USER CODE BEGIN 4 */

/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}
#ifdef USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
