
## Clock 100 MHz
set_property -dict { PACKAGE_PIN E3 IOSTANDARD LVCMOS33 } [get_ports { CLK100MHZ }]
create_clock -add -name sys_clk_pin -period 10.000 -waveform {0 5} [get_ports { CLK100MHZ }]

## Reset
## Gi? nguyên chân CPU_RESETN theo file XDC ?ã ki?m tra tr??c ?ó.
## N?u chân reset trên bo m?ch c?a b?n là nút CPU_RESETN chu?n Arty A7:
set_property -dict { PACKAGE_PIN C2 IOSTANDARD LVCMOS33 } [get_ports { CPU_RESETN }]
set_property PULLUP true [get_ports { CPU_RESETN }]

## Push buttons
set_property -dict { PACKAGE_PIN D9 IOSTANDARD LVCMOS33 } [get_ports { BTN0 }]
set_property -dict { PACKAGE_PIN C9 IOSTANDARD LVCMOS33 } [get_ports { BTN1 }]
set_property -dict { PACKAGE_PIN B9 IOSTANDARD LVCMOS33 } [get_ports { BTN2 }]
set_property -dict { PACKAGE_PIN B8 IOSTANDARD LVCMOS33 } [get_ports { BTN3 }]

## TFT ILI9341 - JA
set_property -dict { PACKAGE_PIN G13 IOSTANDARD LVCMOS33 } [get_ports { TFT_SCK }]
set_property -dict { PACKAGE_PIN B11 IOSTANDARD LVCMOS33 } [get_ports { TFT_MOSI }]
set_property -dict { PACKAGE_PIN A11 IOSTANDARD LVCMOS33 } [get_ports { TFT_CS }]
set_property -dict { PACKAGE_PIN D12 IOSTANDARD LVCMOS33 } [get_ports { TFT_DC }]
set_property -dict { PACKAGE_PIN D13 IOSTANDARD LVCMOS33 } [get_ports { TFT_RST }]

## Không dùng MISO vì ILI9341 ch? nh?n d? li?u trong thi?t k? này.
