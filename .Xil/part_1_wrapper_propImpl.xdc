set_property SRC_FILE_INFO {cfile:/users/local/SECTI/part_1_student_2026/part_1.gen/sources_1/bd/part_1/ip/part_1_clk_wiz_0_0/part_1_clk_wiz_0_0.xdc rfile:../part_1.gen/sources_1/bd/part_1/ip/part_1_clk_wiz_0_0/part_1_clk_wiz_0_0.xdc id:1 order:EARLY scoped_inst:part_1_i/clk_wiz_0/inst} [current_design]
set_property SRC_FILE_INFO {cfile:/users/local/SECTI/part_1_student_2026/part_1.gen/sources_1/bd/part_1/ip/part_1_processing_system7_0_0/part_1_processing_system7_0_0.xdc rfile:../part_1.gen/sources_1/bd/part_1/ip/part_1_processing_system7_0_0/part_1_processing_system7_0_0.xdc id:2 order:EARLY scoped_inst:part_1_i/processing_system7_0/inst} [current_design]
current_instance part_1_i/clk_wiz_0/inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.1
current_instance
current_instance part_1_i/processing_system7_0/inst
set_property src_info {type:SCOPED_XDC file:2 line:21 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter clk_fpga_0 0.3
