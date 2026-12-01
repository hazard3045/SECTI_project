# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "h_active" -parent ${Page_0}
  ipgui::add_param $IPINST -name "h_f_porch" -parent ${Page_0}
  ipgui::add_param $IPINST -name "h_size" -parent ${Page_0}
  ipgui::add_param $IPINST -name "h_syncpulse" -parent ${Page_0}
  ipgui::add_param $IPINST -name "v_active" -parent ${Page_0}
  ipgui::add_param $IPINST -name "v_f_porch" -parent ${Page_0}
  ipgui::add_param $IPINST -name "v_size" -parent ${Page_0}
  ipgui::add_param $IPINST -name "v_syncpulse" -parent ${Page_0}


}

proc update_PARAM_VALUE.h_active { PARAM_VALUE.h_active } {
	# Procedure called to update h_active when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.h_active { PARAM_VALUE.h_active } {
	# Procedure called to validate h_active
	return true
}

proc update_PARAM_VALUE.h_f_porch { PARAM_VALUE.h_f_porch } {
	# Procedure called to update h_f_porch when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.h_f_porch { PARAM_VALUE.h_f_porch } {
	# Procedure called to validate h_f_porch
	return true
}

proc update_PARAM_VALUE.h_size { PARAM_VALUE.h_size } {
	# Procedure called to update h_size when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.h_size { PARAM_VALUE.h_size } {
	# Procedure called to validate h_size
	return true
}

proc update_PARAM_VALUE.h_syncpulse { PARAM_VALUE.h_syncpulse } {
	# Procedure called to update h_syncpulse when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.h_syncpulse { PARAM_VALUE.h_syncpulse } {
	# Procedure called to validate h_syncpulse
	return true
}

proc update_PARAM_VALUE.v_active { PARAM_VALUE.v_active } {
	# Procedure called to update v_active when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.v_active { PARAM_VALUE.v_active } {
	# Procedure called to validate v_active
	return true
}

proc update_PARAM_VALUE.v_f_porch { PARAM_VALUE.v_f_porch } {
	# Procedure called to update v_f_porch when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.v_f_porch { PARAM_VALUE.v_f_porch } {
	# Procedure called to validate v_f_porch
	return true
}

proc update_PARAM_VALUE.v_size { PARAM_VALUE.v_size } {
	# Procedure called to update v_size when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.v_size { PARAM_VALUE.v_size } {
	# Procedure called to validate v_size
	return true
}

proc update_PARAM_VALUE.v_syncpulse { PARAM_VALUE.v_syncpulse } {
	# Procedure called to update v_syncpulse when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.v_syncpulse { PARAM_VALUE.v_syncpulse } {
	# Procedure called to validate v_syncpulse
	return true
}


proc update_MODELPARAM_VALUE.h_size { MODELPARAM_VALUE.h_size PARAM_VALUE.h_size } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.h_size}] ${MODELPARAM_VALUE.h_size}
}

proc update_MODELPARAM_VALUE.h_active { MODELPARAM_VALUE.h_active PARAM_VALUE.h_active } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.h_active}] ${MODELPARAM_VALUE.h_active}
}

proc update_MODELPARAM_VALUE.h_f_porch { MODELPARAM_VALUE.h_f_porch PARAM_VALUE.h_f_porch } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.h_f_porch}] ${MODELPARAM_VALUE.h_f_porch}
}

proc update_MODELPARAM_VALUE.h_syncpulse { MODELPARAM_VALUE.h_syncpulse PARAM_VALUE.h_syncpulse } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.h_syncpulse}] ${MODELPARAM_VALUE.h_syncpulse}
}

proc update_MODELPARAM_VALUE.v_size { MODELPARAM_VALUE.v_size PARAM_VALUE.v_size } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.v_size}] ${MODELPARAM_VALUE.v_size}
}

proc update_MODELPARAM_VALUE.v_active { MODELPARAM_VALUE.v_active PARAM_VALUE.v_active } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.v_active}] ${MODELPARAM_VALUE.v_active}
}

proc update_MODELPARAM_VALUE.v_f_porch { MODELPARAM_VALUE.v_f_porch PARAM_VALUE.v_f_porch } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.v_f_porch}] ${MODELPARAM_VALUE.v_f_porch}
}

proc update_MODELPARAM_VALUE.v_syncpulse { MODELPARAM_VALUE.v_syncpulse PARAM_VALUE.v_syncpulse } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.v_syncpulse}] ${MODELPARAM_VALUE.v_syncpulse}
}

