# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: /users/local/SECTI/part_1_student_2026/vitis/app_qr_system/_ide/scripts/systemdebugger_app_qr_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source /users/local/SECTI/part_1_student_2026/vitis/app_qr_system/_ide/scripts/systemdebugger_app_qr_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zed 210248B189E1" && level==0 && jtag_device_ctx=="jsn-Zed-210248B189E1-23727093-0"}
fpga -file /users/local/SECTI/part_1_student_2026/vitis/app_qr/_ide/bitstream/part_1_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw /users/local/SECTI/part_1_student_2026/vitis/part_1_wrapper/export/part_1_wrapper/hw/part_1_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source /users/local/SECTI/part_1_student_2026/vitis/app_qr/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow /users/local/SECTI/part_1_student_2026/vitis/app_qr/Debug/app_qr.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
