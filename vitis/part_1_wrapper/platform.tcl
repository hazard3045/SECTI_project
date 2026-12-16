# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct /users/local/SECTI/part_1_student_2026/vitis/part_1_wrapper/platform.tcl
# 
# OR launch xsct and run below command.
# source /users/local/SECTI/part_1_student_2026/vitis/part_1_wrapper/platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {part_1_wrapper}\
-hw {/users/local/SECTI/part_1_student_2026/part_1_wrapper.xsa}\
-fsbl-target {psu_cortexa53_0} -out {/users/local/SECTI/part_1_student_2026/vitis}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {part_1_wrapper}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
platform generate
platform active {part_1_wrapper}
platform config -updatehw {/users/local/SECTI/part_1_student_2026/part_1_wrapper.xsa}
platform generate -domains 
platform config -updatehw {/users/local/SECTI/part_1_student_2026/part_1_wrapper.xsa}
platform generate -domains 
platform generate
