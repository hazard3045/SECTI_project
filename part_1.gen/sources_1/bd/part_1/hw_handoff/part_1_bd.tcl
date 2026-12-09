
################################################################
# This is a generated script based on design: part_1
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2020.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source part_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# prime, optimus, frame_composition, reg0_gen, reg1_gen, reg2_gen, reg3_gen, reg4_gen, reg5_gen, vga_timing

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z020clg484-1
   set_property BOARD_PART em.avnet.com:zed:part0:1.4 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name part_1

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set VGA_B [ create_bd_port -dir O -from 3 -to 0 VGA_B ]
  set VGA_G [ create_bd_port -dir O -from 3 -to 0 VGA_G ]
  set VGA_R [ create_bd_port -dir O -from 3 -to 0 VGA_R ]
  set hsync [ create_bd_port -dir O hsync ]
  set reset_rtl [ create_bd_port -dir I -type rst reset_rtl ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_HIGH} \
 ] $reset_rtl
  set sys_clock [ create_bd_port -dir I -type clk -freq_hz 100000000 sys_clock ]
  set_property -dict [ list \
   CONFIG.PHASE {0.000} \
 ] $sys_clock
  set vsync [ create_bd_port -dir O vsync ]

  # Create instance: Sync, and set properties
  set block_name prime
  set block_cell_name Sync
  if { [catch {set Sync [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $Sync eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.delay {6} \
 ] $Sync

  # Create instance: Transformer, and set properties
  set block_name optimus
  set block_cell_name Transformer
  if { [catch {set Transformer [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $Transformer eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: clk_wiz_0, and set properties
  set clk_wiz_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_0 ]
  set_property -dict [ list \
   CONFIG.CLKOUT1_JITTER {181.828} \
   CONFIG.CLKOUT1_PHASE_ERROR {104.359} \
   CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {25.000} \
   CONFIG.CLK_IN1_BOARD_INTERFACE {sys_clock} \
   CONFIG.MMCM_CLKFBOUT_MULT_F {9.125} \
   CONFIG.MMCM_CLKOUT0_DIVIDE_F {36.500} \
   CONFIG.MMCM_DIVCLK_DIVIDE {1} \
   CONFIG.USE_BOARD_FLOW {true} \
   CONFIG.USE_LOCKED {false} \
   CONFIG.USE_RESET {false} \
 ] $clk_wiz_0

  # Create instance: frame_composition_0, and set properties
  set block_name frame_composition
  set block_cell_name frame_composition_0
  if { [catch {set frame_composition_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $frame_composition_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.G_HEADER_FILE {/users/local/SECTI/part_1_student_2026/src/SEH_QR_Code_Demo.txt} \
 ] $frame_composition_0

  # Create instance: proc_sys_reset_0, and set properties
  set proc_sys_reset_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_0 ]

  # Create instance: reg0_gen_0, and set properties
  set block_name reg0_gen
  set block_cell_name reg0_gen_0
  if { [catch {set reg0_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reg0_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: reg1_gen_0, and set properties
  set block_name reg1_gen
  set block_cell_name reg1_gen_0
  if { [catch {set reg1_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reg1_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: reg2_gen_0, and set properties
  set block_name reg2_gen
  set block_cell_name reg2_gen_0
  if { [catch {set reg2_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reg2_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: reg3_gen_0, and set properties
  set block_name reg3_gen
  set block_cell_name reg3_gen_0
  if { [catch {set reg3_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reg3_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [ list \
   CONFIG.mask {5} \
 ] $reg3_gen_0

  # Create instance: reg4_gen_0, and set properties
  set block_name reg4_gen
  set block_cell_name reg4_gen_0
  if { [catch {set reg4_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reg4_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: reg5_gen_0, and set properties
  set block_name reg5_gen
  set block_cell_name reg5_gen_0
  if { [catch {set reg5_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reg5_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: vga_timing_0, and set properties
  set block_name vga_timing
  set block_cell_name vga_timing_0
  if { [catch {set vga_timing_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $vga_timing_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create port connections
  connect_bd_net -net Sync_out_VGA_B [get_bd_ports VGA_B] [get_bd_pins Sync/out_VGA_B]
  connect_bd_net -net Sync_out_VGA_G [get_bd_ports VGA_G] [get_bd_pins Sync/out_VGA_G]
  connect_bd_net -net Sync_out_VGA_R [get_bd_ports VGA_R] [get_bd_pins Sync/out_VGA_R]
  connect_bd_net -net clk_wiz_0_clk_out1 [get_bd_pins Sync/clk] [get_bd_pins Transformer/clk] [get_bd_pins clk_wiz_0/clk_out1] [get_bd_pins frame_composition_0/clk] [get_bd_pins proc_sys_reset_0/slowest_sync_clk] [get_bd_pins reg0_gen_0/clk] [get_bd_pins reg1_gen_0/clk] [get_bd_pins reg2_gen_0/clk] [get_bd_pins reg3_gen_0/clk] [get_bd_pins reg4_gen_0/clk] [get_bd_pins reg5_gen_0/clk] [get_bd_pins vga_timing_0/clk]
  connect_bd_net -net frame_composition_0_VGA_B [get_bd_pins frame_composition_0/VGA_B] [get_bd_pins reg0_gen_0/VGA_B]
  connect_bd_net -net frame_composition_0_VGA_G [get_bd_pins frame_composition_0/VGA_G] [get_bd_pins reg0_gen_0/VGA_G]
  connect_bd_net -net frame_composition_0_VGA_R [get_bd_pins frame_composition_0/VGA_R] [get_bd_pins reg0_gen_0/VGA_R]
  connect_bd_net -net optimus_0_module_x [get_bd_pins Transformer/module_x] [get_bd_pins reg0_gen_0/module_x]
  connect_bd_net -net optimus_0_module_y [get_bd_pins Transformer/module_y] [get_bd_pins reg0_gen_0/module_y]
  connect_bd_net -net optimus_0_region [get_bd_pins Transformer/region] [get_bd_pins reg0_gen_0/n]
  connect_bd_net -net prime_0_out_hsync [get_bd_ports hsync] [get_bd_pins Sync/out_hsync]
  connect_bd_net -net prime_0_out_vsync [get_bd_ports vsync] [get_bd_pins Sync/out_vsync]
  connect_bd_net -net proc_sys_reset_0_peripheral_aresetn [get_bd_pins Sync/rst_n] [get_bd_pins Transformer/rst_n] [get_bd_pins frame_composition_0/rst_n] [get_bd_pins proc_sys_reset_0/peripheral_aresetn] [get_bd_pins reg0_gen_0/rst_n] [get_bd_pins reg1_gen_0/rst_n] [get_bd_pins reg2_gen_0/rst_n] [get_bd_pins reg3_gen_0/rst_n] [get_bd_pins reg4_gen_0/rst_n] [get_bd_pins reg5_gen_0/rst_n] [get_bd_pins vga_timing_0/rst_n]
  connect_bd_net -net reg0_gen_0_out_VGA_B [get_bd_pins reg0_gen_0/out_VGA_B] [get_bd_pins reg1_gen_0/VGA_B]
  connect_bd_net -net reg0_gen_0_out_VGA_G [get_bd_pins reg0_gen_0/out_VGA_G] [get_bd_pins reg1_gen_0/VGA_G]
  connect_bd_net -net reg0_gen_0_out_VGA_R [get_bd_pins reg0_gen_0/out_VGA_R] [get_bd_pins reg1_gen_0/VGA_R]
  connect_bd_net -net reg0_gen_0_out_module_x [get_bd_pins reg0_gen_0/out_module_x] [get_bd_pins reg1_gen_0/module_x]
  connect_bd_net -net reg0_gen_0_out_module_y [get_bd_pins reg0_gen_0/out_module_y] [get_bd_pins reg1_gen_0/module_y]
  connect_bd_net -net reg0_gen_0_out_n [get_bd_pins reg0_gen_0/out_n] [get_bd_pins reg1_gen_0/n]
  connect_bd_net -net reg0_gen_0_reserved [get_bd_pins reg0_gen_0/reserved] [get_bd_pins reg1_gen_0/reserved]
  connect_bd_net -net reg1_gen_0_out_VGA_B [get_bd_pins reg1_gen_0/out_VGA_B] [get_bd_pins reg2_gen_0/VGA_B]
  connect_bd_net -net reg1_gen_0_out_VGA_G [get_bd_pins reg1_gen_0/out_VGA_G] [get_bd_pins reg2_gen_0/VGA_G]
  connect_bd_net -net reg1_gen_0_out_VGA_R [get_bd_pins reg1_gen_0/out_VGA_R] [get_bd_pins reg2_gen_0/VGA_R]
  connect_bd_net -net reg1_gen_0_out_module_x [get_bd_pins reg1_gen_0/out_module_x] [get_bd_pins reg2_gen_0/module_x]
  connect_bd_net -net reg1_gen_0_out_module_y [get_bd_pins reg1_gen_0/out_module_y] [get_bd_pins reg2_gen_0/module_y]
  connect_bd_net -net reg1_gen_0_out_n [get_bd_pins reg1_gen_0/out_n] [get_bd_pins reg2_gen_0/n]
  connect_bd_net -net reg1_gen_0_out_reserved [get_bd_pins reg1_gen_0/out_reserved] [get_bd_pins reg2_gen_0/reserved]
  connect_bd_net -net reg2_gen_0_out_VGA_B [get_bd_pins reg2_gen_0/out_VGA_B] [get_bd_pins reg3_gen_0/VGA_B]
  connect_bd_net -net reg2_gen_0_out_VGA_G [get_bd_pins reg2_gen_0/out_VGA_G] [get_bd_pins reg3_gen_0/VGA_G]
  connect_bd_net -net reg2_gen_0_out_VGA_R [get_bd_pins reg2_gen_0/out_VGA_R] [get_bd_pins reg3_gen_0/VGA_R]
  connect_bd_net -net reg2_gen_0_out_module_x [get_bd_pins reg2_gen_0/out_module_x] [get_bd_pins reg3_gen_0/module_x]
  connect_bd_net -net reg2_gen_0_out_module_y [get_bd_pins reg2_gen_0/out_module_y] [get_bd_pins reg3_gen_0/module_y]
  connect_bd_net -net reg2_gen_0_out_n [get_bd_pins reg2_gen_0/out_n] [get_bd_pins reg3_gen_0/n]
  connect_bd_net -net reg2_gen_0_out_reserved [get_bd_pins reg2_gen_0/out_reserved] [get_bd_pins reg3_gen_0/reserved]
  connect_bd_net -net reg3_gen_0_out_VGA_B [get_bd_pins reg3_gen_0/out_VGA_B] [get_bd_pins reg4_gen_0/VGA_B]
  connect_bd_net -net reg3_gen_0_out_VGA_G [get_bd_pins reg3_gen_0/out_VGA_G] [get_bd_pins reg4_gen_0/VGA_G]
  connect_bd_net -net reg3_gen_0_out_VGA_R [get_bd_pins reg3_gen_0/out_VGA_R] [get_bd_pins reg4_gen_0/VGA_R]
  connect_bd_net -net reg3_gen_0_out_module_x [get_bd_pins reg3_gen_0/out_module_x] [get_bd_pins reg4_gen_0/module_x]
  connect_bd_net -net reg3_gen_0_out_module_y [get_bd_pins reg3_gen_0/out_module_y] [get_bd_pins reg4_gen_0/module_y]
  connect_bd_net -net reg3_gen_0_out_n [get_bd_pins reg3_gen_0/out_n] [get_bd_pins reg4_gen_0/n]
  connect_bd_net -net reg3_gen_0_out_reserved [get_bd_pins reg3_gen_0/out_reserved] [get_bd_pins reg4_gen_0/reserved]
  connect_bd_net -net reg4_gen_0_out_VGA_B [get_bd_pins reg4_gen_0/out_VGA_B] [get_bd_pins reg5_gen_0/VGA_B]
  connect_bd_net -net reg4_gen_0_out_VGA_G [get_bd_pins reg4_gen_0/out_VGA_G] [get_bd_pins reg5_gen_0/VGA_G]
  connect_bd_net -net reg4_gen_0_out_VGA_R [get_bd_pins reg4_gen_0/out_VGA_R] [get_bd_pins reg5_gen_0/VGA_R]
  connect_bd_net -net reg4_gen_0_out_module_x [get_bd_pins reg4_gen_0/out_module_x] [get_bd_pins reg5_gen_0/module_x]
  connect_bd_net -net reg4_gen_0_out_module_y [get_bd_pins reg4_gen_0/out_module_y] [get_bd_pins reg5_gen_0/module_y]
  connect_bd_net -net reg4_gen_0_out_n [get_bd_pins reg4_gen_0/out_n] [get_bd_pins reg5_gen_0/n]
  connect_bd_net -net reg4_gen_0_out_reserved [get_bd_pins reg4_gen_0/out_reserved] [get_bd_pins reg5_gen_0/reserved]
  connect_bd_net -net reg5_gen_0_out_VGA_B [get_bd_pins Sync/VGA_B] [get_bd_pins reg5_gen_0/out_VGA_B]
  connect_bd_net -net reg5_gen_0_out_VGA_G [get_bd_pins Sync/VGA_G] [get_bd_pins reg5_gen_0/out_VGA_G]
  connect_bd_net -net reg5_gen_0_out_VGA_R [get_bd_pins Sync/VGA_R] [get_bd_pins reg5_gen_0/out_VGA_R]
  connect_bd_net -net reset_rtl_1 [get_bd_ports reset_rtl] [get_bd_pins proc_sys_reset_0/ext_reset_in]
  connect_bd_net -net sys_clock_1 [get_bd_ports sys_clock] [get_bd_pins clk_wiz_0/clk_in1]
  connect_bd_net -net vga_timing_0_hsync [get_bd_pins Sync/hsync] [get_bd_pins vga_timing_0/hsync]
  connect_bd_net -net vga_timing_0_pixel_x [get_bd_pins Transformer/pixel_x] [get_bd_pins frame_composition_0/pixel_x] [get_bd_pins vga_timing_0/pixel_x]
  connect_bd_net -net vga_timing_0_pixel_y [get_bd_pins Transformer/pixel_y] [get_bd_pins frame_composition_0/pixel_y] [get_bd_pins vga_timing_0/pixel_y]
  connect_bd_net -net vga_timing_0_ven [get_bd_pins Transformer/ven] [get_bd_pins frame_composition_0/ven] [get_bd_pins vga_timing_0/ven]
  connect_bd_net -net vga_timing_0_vsync [get_bd_pins Sync/vsync] [get_bd_pins vga_timing_0/vsync]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


