//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Tue Dec 15 20:11:49 2026
//Host        : LAPTOP-917SGAVI running 64-bit major release  (build 9200)
//Command     : generate_target design_2_wrapper.bd
//Design      : design_2_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_2_wrapper
   (LED_OUT_0,
    key_tri_i,
    led_tri_o,
    pwm,
    reset,
    sys_clock,
    usb_uart_rxd,
    usb_uart_txd);
  output [3:0]LED_OUT_0;
  input [3:0]key_tri_i;
  output [3:0]led_tri_o;
  output pwm;
  input reset;
  input sys_clock;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire [3:0]LED_OUT_0;
  wire [3:0]key_tri_i;
  wire [3:0]led_tri_o;
  wire pwm;
  wire reset;
  wire sys_clock;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  design_2 design_2_i
       (.LED_OUT_0(LED_OUT_0),
        .key_tri_i(key_tri_i),
        .led_tri_o(led_tri_o),
        .pwm(pwm),
        .reset(reset),
        .sys_clock(sys_clock),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
