# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\bai_tap\TK_HTN\lab8_IP\vitis\muldiv_ip_wrapper\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\bai_tap\TK_HTN\lab8_IP\vitis\muldiv_ip_wrapper\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {muldiv_ip_wrapper}\
-hw {D:\bai_tap\TK_HTN\lab8_IP\project_1\muldiv_ip_wrapper.xsa}\
-out {D:/bai_tap/TK_HTN/lab8_IP/vitis}

platform write
domain create -name {standalone_microblaze_0} -display-name {standalone_microblaze_0} -os {standalone} -proc {microblaze_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {muldiv_ip_wrapper}
platform generate -quick
platform generate
platform generate
platform generate
