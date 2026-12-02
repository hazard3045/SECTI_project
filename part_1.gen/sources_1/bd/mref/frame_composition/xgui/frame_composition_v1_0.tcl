# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "G_HEADER_FILE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "nb_col" -parent ${Page_0}
  ipgui::add_param $IPINST -name "nb_lines" -parent ${Page_0}


}

proc update_PARAM_VALUE.G_HEADER_FILE { PARAM_VALUE.G_HEADER_FILE } {
	# Procedure called to update G_HEADER_FILE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.G_HEADER_FILE { PARAM_VALUE.G_HEADER_FILE } {
	# Procedure called to validate G_HEADER_FILE
	return true
}

proc update_PARAM_VALUE.nb_col { PARAM_VALUE.nb_col } {
	# Procedure called to update nb_col when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.nb_col { PARAM_VALUE.nb_col } {
	# Procedure called to validate nb_col
	return true
}

proc update_PARAM_VALUE.nb_lines { PARAM_VALUE.nb_lines } {
	# Procedure called to update nb_lines when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.nb_lines { PARAM_VALUE.nb_lines } {
	# Procedure called to validate nb_lines
	return true
}


proc update_MODELPARAM_VALUE.nb_lines { MODELPARAM_VALUE.nb_lines PARAM_VALUE.nb_lines } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.nb_lines}] ${MODELPARAM_VALUE.nb_lines}
}

proc update_MODELPARAM_VALUE.nb_col { MODELPARAM_VALUE.nb_col PARAM_VALUE.nb_col } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.nb_col}] ${MODELPARAM_VALUE.nb_col}
}

proc update_MODELPARAM_VALUE.G_HEADER_FILE { MODELPARAM_VALUE.G_HEADER_FILE PARAM_VALUE.G_HEADER_FILE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.G_HEADER_FILE}] ${MODELPARAM_VALUE.G_HEADER_FILE}
}

