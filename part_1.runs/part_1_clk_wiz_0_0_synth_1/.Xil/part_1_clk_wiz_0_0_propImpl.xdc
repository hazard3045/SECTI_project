set_property SRC_FILE_INFO {cfile:/users/local/SECTI/part_1_student_2026/part_1.gen/sources_1/bd/part_1/ip/part_1_clk_wiz_0_0/part_1_clk_wiz_0_0.xdc rfile:../../../part_1.gen/sources_1/bd/part_1/ip/part_1_clk_wiz_0_0/part_1_clk_wiz_0_0.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.1
