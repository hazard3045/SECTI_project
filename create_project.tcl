# SECTI - project setup for Part 1 (Vivado 2020.2)
# Run from the directory that contains this script:  source create_project.tcl

create_project part_1 . -part xc7z020clg484-1

set_property board_part em.avnet.com:zed:part0:1.4 [current_project]
set_property target_language VHDL [current_project]

# Design sources, constraints and simulation sources
import_files -norecurse {src/vga_timing.vhd src/frame_composition.vhd src/SinglePortROMFileInitGeneric.vhd}
import_files -fileset constrs_1 -norecurse secti_constraints.xdc
set_property target_constrs_file [get_files secti_constraints.xdc] [current_fileset -constrset]
import_files -fileset sim_1 -norecurse sim/tb_vga_timing.vhd
set_property top tb_vga_timing [get_filesets sim_1]

# Absolute path of the header memory file (used by synthesis and simulation)
set header_file [file normalize src/SEH_QR_Code_Demo.txt]

create_bd_design "part_1"

make_wrapper -files [get_files part_1.srcs/sources_1/bd/part_1/part_1.bd] -top
add_files -norecurse part_1.srcs/sources_1/bd/part_1/hdl/part_1_wrapper.vhd

set_property top part_1_wrapper [current_fileset]

create_bd_cell -type module -reference frame_composition frame_composition_0
create_bd_cell -type module -reference vga_timing vga_timing_0
create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_0

set_property CONFIG.G_HEADER_FILE $header_file [get_bd_cells frame_composition_0]

set_property -dict [list CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {25.000} CONFIG.USE_LOCKED {false} CONFIG.USE_RESET {false} CONFIG.MMCM_DIVCLK_DIVIDE {1} CONFIG.MMCM_CLKFBOUT_MULT_F {9.125} CONFIG.MMCM_CLKOUT0_DIVIDE_F {36.500} CONFIG.CLKOUT1_JITTER {181.828} CONFIG.CLKOUT1_PHASE_ERROR {104.359}] [get_bd_cells clk_wiz_0]
apply_bd_automation -rule xilinx.com:bd_rule:board -config { Board_Interface {sys_clock ( System clock ) } Manual_Source {Auto}}  [get_bd_pins clk_wiz_0/clk_in1]

create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_0
apply_bd_automation -rule xilinx.com:bd_rule:clkrst -config {Clk "/clk_wiz_0/clk_out1 (25 MHz)" }  [get_bd_pins frame_composition_0/clk]
apply_bd_automation -rule xilinx.com:bd_rule:clkrst -config {Clk "/clk_wiz_0/clk_out1 (25 MHz)" }  [get_bd_pins vga_timing_0/clk]

# External reset: push button BTNC (active high, see secti_constraints.xdc)
create_bd_port -dir I -type rst reset_rtl
set_property CONFIG.POLARITY ACTIVE_HIGH [get_bd_ports reset_rtl]
connect_bd_net [get_bd_ports reset_rtl] [get_bd_pins proc_sys_reset_0/ext_reset_in]
set_property CONFIG.C_EXT_RESET_HIGH {1} [get_bd_cells proc_sys_reset_0]

apply_bd_automation -rule xilinx.com:bd_rule:clkrst -config { Clk {/clk_wiz_0/clk_out1 (25 MHz)} Freq {100} Ref_Clk0 {} Ref_Clk1 {} Ref_Clk2 {}}  [get_bd_pins proc_sys_reset_0/slowest_sync_clk]

make_bd_pins_external  [get_bd_pins frame_composition_0/VGA_R]
make_bd_pins_external  [get_bd_pins frame_composition_0/VGA_G]
make_bd_pins_external  [get_bd_pins frame_composition_0/VGA_B]
make_bd_pins_external  [get_bd_pins vga_timing_0/hsync]
make_bd_pins_external  [get_bd_pins vga_timing_0/vsync]
set_property name hsync [get_bd_ports hsync_0]
set_property name vsync [get_bd_ports vsync_0]
set_property name VGA_R [get_bd_ports VGA_R_0]
set_property name VGA_G [get_bd_ports VGA_G_0]
set_property name VGA_B [get_bd_ports VGA_B_0]

connect_bd_net [get_bd_pins vga_timing_0/pixel_x] [get_bd_pins frame_composition_0/pixel_x]
connect_bd_net [get_bd_pins vga_timing_0/pixel_y] [get_bd_pins frame_composition_0/pixel_y]
connect_bd_net [get_bd_pins vga_timing_0/ven] [get_bd_pins frame_composition_0/ven]
connect_bd_net [get_bd_pins frame_composition_0/rst_n] [get_bd_pins proc_sys_reset_0/peripheral_aresetn]
connect_bd_net [get_bd_pins vga_timing_0/rst_n] [get_bd_pins proc_sys_reset_0/peripheral_aresetn]

regenerate_bd_layout
validate_bd_design
save_bd_design
