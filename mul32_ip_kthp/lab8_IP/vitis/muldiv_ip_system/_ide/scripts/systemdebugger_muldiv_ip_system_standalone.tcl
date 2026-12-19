# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: D:\bai_tap\TK_HTN\lab8_IP\vitis\muldiv_ip_system\_ide\scripts\systemdebugger_muldiv_ip_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source D:\bai_tap\TK_HTN\lab8_IP\vitis\muldiv_ip_system\_ide\scripts\systemdebugger_muldiv_ip_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Arty 210319A27898A" && level==0 && jtag_device_ctx=="jsn-Arty-210319A27898A-0362d093-0"}
fpga -file D:/bai_tap/TK_HTN/lab8_IP/vitis/muldiv_ip/_ide/bitstream/muldiv_ip_wrapper.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw D:/bai_tap/TK_HTN/lab8_IP/vitis/muldiv_ip_wrapper/export/muldiv_ip_wrapper/hw/muldiv_ip_wrapper.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow D:/bai_tap/TK_HTN/lab8_IP/vitis/muldiv_ip/Debug/muldiv_ip.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
