# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "C_AXI_ADDR_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_ARUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_AWUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_BUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_DATA_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_ID_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_PROTOCOL" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_RUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_SUPPORTS_USER_SIGNALS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_AXI_WUSER_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_NUM_SLR_CROSSINGS" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MASTER_AR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MASTER_AW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MASTER_B" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MASTER_R" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MASTER_W" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MIDDLE_AR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MIDDLE_AW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MIDDLE_B" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MIDDLE_R" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_MIDDLE_W" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_SLAVE_AR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_SLAVE_AW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_SLAVE_B" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_SLAVE_R" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_PIPELINES_SLAVE_W" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_REG_CONFIG_AR" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_REG_CONFIG_AW" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_REG_CONFIG_B" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_REG_CONFIG_R" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_REG_CONFIG_W" -parent ${Page_0}
  ipgui::add_param $IPINST -name "C_RESERVE_MODE" -parent ${Page_0}


}

proc update_PARAM_VALUE.C_AXI_ADDR_WIDTH { PARAM_VALUE.C_AXI_ADDR_WIDTH } {
	# Procedure called to update C_AXI_ADDR_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_ADDR_WIDTH { PARAM_VALUE.C_AXI_ADDR_WIDTH } {
	# Procedure called to validate C_AXI_ADDR_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_ARUSER_WIDTH { PARAM_VALUE.C_AXI_ARUSER_WIDTH } {
	# Procedure called to update C_AXI_ARUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_ARUSER_WIDTH { PARAM_VALUE.C_AXI_ARUSER_WIDTH } {
	# Procedure called to validate C_AXI_ARUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_AWUSER_WIDTH { PARAM_VALUE.C_AXI_AWUSER_WIDTH } {
	# Procedure called to update C_AXI_AWUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_AWUSER_WIDTH { PARAM_VALUE.C_AXI_AWUSER_WIDTH } {
	# Procedure called to validate C_AXI_AWUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_BUSER_WIDTH { PARAM_VALUE.C_AXI_BUSER_WIDTH } {
	# Procedure called to update C_AXI_BUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_BUSER_WIDTH { PARAM_VALUE.C_AXI_BUSER_WIDTH } {
	# Procedure called to validate C_AXI_BUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_DATA_WIDTH { PARAM_VALUE.C_AXI_DATA_WIDTH } {
	# Procedure called to update C_AXI_DATA_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_DATA_WIDTH { PARAM_VALUE.C_AXI_DATA_WIDTH } {
	# Procedure called to validate C_AXI_DATA_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_ID_WIDTH { PARAM_VALUE.C_AXI_ID_WIDTH } {
	# Procedure called to update C_AXI_ID_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_ID_WIDTH { PARAM_VALUE.C_AXI_ID_WIDTH } {
	# Procedure called to validate C_AXI_ID_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_PROTOCOL { PARAM_VALUE.C_AXI_PROTOCOL } {
	# Procedure called to update C_AXI_PROTOCOL when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_PROTOCOL { PARAM_VALUE.C_AXI_PROTOCOL } {
	# Procedure called to validate C_AXI_PROTOCOL
	return true
}

proc update_PARAM_VALUE.C_AXI_RUSER_WIDTH { PARAM_VALUE.C_AXI_RUSER_WIDTH } {
	# Procedure called to update C_AXI_RUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_RUSER_WIDTH { PARAM_VALUE.C_AXI_RUSER_WIDTH } {
	# Procedure called to validate C_AXI_RUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS { PARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS } {
	# Procedure called to update C_AXI_SUPPORTS_USER_SIGNALS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS { PARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS } {
	# Procedure called to validate C_AXI_SUPPORTS_USER_SIGNALS
	return true
}

proc update_PARAM_VALUE.C_AXI_WUSER_WIDTH { PARAM_VALUE.C_AXI_WUSER_WIDTH } {
	# Procedure called to update C_AXI_WUSER_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_AXI_WUSER_WIDTH { PARAM_VALUE.C_AXI_WUSER_WIDTH } {
	# Procedure called to validate C_AXI_WUSER_WIDTH
	return true
}

proc update_PARAM_VALUE.C_NUM_SLR_CROSSINGS { PARAM_VALUE.C_NUM_SLR_CROSSINGS } {
	# Procedure called to update C_NUM_SLR_CROSSINGS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_NUM_SLR_CROSSINGS { PARAM_VALUE.C_NUM_SLR_CROSSINGS } {
	# Procedure called to validate C_NUM_SLR_CROSSINGS
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MASTER_AR { PARAM_VALUE.C_PIPELINES_MASTER_AR } {
	# Procedure called to update C_PIPELINES_MASTER_AR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MASTER_AR { PARAM_VALUE.C_PIPELINES_MASTER_AR } {
	# Procedure called to validate C_PIPELINES_MASTER_AR
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MASTER_AW { PARAM_VALUE.C_PIPELINES_MASTER_AW } {
	# Procedure called to update C_PIPELINES_MASTER_AW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MASTER_AW { PARAM_VALUE.C_PIPELINES_MASTER_AW } {
	# Procedure called to validate C_PIPELINES_MASTER_AW
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MASTER_B { PARAM_VALUE.C_PIPELINES_MASTER_B } {
	# Procedure called to update C_PIPELINES_MASTER_B when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MASTER_B { PARAM_VALUE.C_PIPELINES_MASTER_B } {
	# Procedure called to validate C_PIPELINES_MASTER_B
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MASTER_R { PARAM_VALUE.C_PIPELINES_MASTER_R } {
	# Procedure called to update C_PIPELINES_MASTER_R when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MASTER_R { PARAM_VALUE.C_PIPELINES_MASTER_R } {
	# Procedure called to validate C_PIPELINES_MASTER_R
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MASTER_W { PARAM_VALUE.C_PIPELINES_MASTER_W } {
	# Procedure called to update C_PIPELINES_MASTER_W when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MASTER_W { PARAM_VALUE.C_PIPELINES_MASTER_W } {
	# Procedure called to validate C_PIPELINES_MASTER_W
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MIDDLE_AR { PARAM_VALUE.C_PIPELINES_MIDDLE_AR } {
	# Procedure called to update C_PIPELINES_MIDDLE_AR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MIDDLE_AR { PARAM_VALUE.C_PIPELINES_MIDDLE_AR } {
	# Procedure called to validate C_PIPELINES_MIDDLE_AR
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MIDDLE_AW { PARAM_VALUE.C_PIPELINES_MIDDLE_AW } {
	# Procedure called to update C_PIPELINES_MIDDLE_AW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MIDDLE_AW { PARAM_VALUE.C_PIPELINES_MIDDLE_AW } {
	# Procedure called to validate C_PIPELINES_MIDDLE_AW
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MIDDLE_B { PARAM_VALUE.C_PIPELINES_MIDDLE_B } {
	# Procedure called to update C_PIPELINES_MIDDLE_B when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MIDDLE_B { PARAM_VALUE.C_PIPELINES_MIDDLE_B } {
	# Procedure called to validate C_PIPELINES_MIDDLE_B
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MIDDLE_R { PARAM_VALUE.C_PIPELINES_MIDDLE_R } {
	# Procedure called to update C_PIPELINES_MIDDLE_R when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MIDDLE_R { PARAM_VALUE.C_PIPELINES_MIDDLE_R } {
	# Procedure called to validate C_PIPELINES_MIDDLE_R
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_MIDDLE_W { PARAM_VALUE.C_PIPELINES_MIDDLE_W } {
	# Procedure called to update C_PIPELINES_MIDDLE_W when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_MIDDLE_W { PARAM_VALUE.C_PIPELINES_MIDDLE_W } {
	# Procedure called to validate C_PIPELINES_MIDDLE_W
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_SLAVE_AR { PARAM_VALUE.C_PIPELINES_SLAVE_AR } {
	# Procedure called to update C_PIPELINES_SLAVE_AR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_SLAVE_AR { PARAM_VALUE.C_PIPELINES_SLAVE_AR } {
	# Procedure called to validate C_PIPELINES_SLAVE_AR
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_SLAVE_AW { PARAM_VALUE.C_PIPELINES_SLAVE_AW } {
	# Procedure called to update C_PIPELINES_SLAVE_AW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_SLAVE_AW { PARAM_VALUE.C_PIPELINES_SLAVE_AW } {
	# Procedure called to validate C_PIPELINES_SLAVE_AW
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_SLAVE_B { PARAM_VALUE.C_PIPELINES_SLAVE_B } {
	# Procedure called to update C_PIPELINES_SLAVE_B when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_SLAVE_B { PARAM_VALUE.C_PIPELINES_SLAVE_B } {
	# Procedure called to validate C_PIPELINES_SLAVE_B
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_SLAVE_R { PARAM_VALUE.C_PIPELINES_SLAVE_R } {
	# Procedure called to update C_PIPELINES_SLAVE_R when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_SLAVE_R { PARAM_VALUE.C_PIPELINES_SLAVE_R } {
	# Procedure called to validate C_PIPELINES_SLAVE_R
	return true
}

proc update_PARAM_VALUE.C_PIPELINES_SLAVE_W { PARAM_VALUE.C_PIPELINES_SLAVE_W } {
	# Procedure called to update C_PIPELINES_SLAVE_W when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_PIPELINES_SLAVE_W { PARAM_VALUE.C_PIPELINES_SLAVE_W } {
	# Procedure called to validate C_PIPELINES_SLAVE_W
	return true
}

proc update_PARAM_VALUE.C_REG_CONFIG_AR { PARAM_VALUE.C_REG_CONFIG_AR } {
	# Procedure called to update C_REG_CONFIG_AR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_REG_CONFIG_AR { PARAM_VALUE.C_REG_CONFIG_AR } {
	# Procedure called to validate C_REG_CONFIG_AR
	return true
}

proc update_PARAM_VALUE.C_REG_CONFIG_AW { PARAM_VALUE.C_REG_CONFIG_AW } {
	# Procedure called to update C_REG_CONFIG_AW when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_REG_CONFIG_AW { PARAM_VALUE.C_REG_CONFIG_AW } {
	# Procedure called to validate C_REG_CONFIG_AW
	return true
}

proc update_PARAM_VALUE.C_REG_CONFIG_B { PARAM_VALUE.C_REG_CONFIG_B } {
	# Procedure called to update C_REG_CONFIG_B when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_REG_CONFIG_B { PARAM_VALUE.C_REG_CONFIG_B } {
	# Procedure called to validate C_REG_CONFIG_B
	return true
}

proc update_PARAM_VALUE.C_REG_CONFIG_R { PARAM_VALUE.C_REG_CONFIG_R } {
	# Procedure called to update C_REG_CONFIG_R when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_REG_CONFIG_R { PARAM_VALUE.C_REG_CONFIG_R } {
	# Procedure called to validate C_REG_CONFIG_R
	return true
}

proc update_PARAM_VALUE.C_REG_CONFIG_W { PARAM_VALUE.C_REG_CONFIG_W } {
	# Procedure called to update C_REG_CONFIG_W when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_REG_CONFIG_W { PARAM_VALUE.C_REG_CONFIG_W } {
	# Procedure called to validate C_REG_CONFIG_W
	return true
}

proc update_PARAM_VALUE.C_RESERVE_MODE { PARAM_VALUE.C_RESERVE_MODE } {
	# Procedure called to update C_RESERVE_MODE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.C_RESERVE_MODE { PARAM_VALUE.C_RESERVE_MODE } {
	# Procedure called to validate C_RESERVE_MODE
	return true
}


proc update_MODELPARAM_VALUE.C_AXI_PROTOCOL { MODELPARAM_VALUE.C_AXI_PROTOCOL PARAM_VALUE.C_AXI_PROTOCOL } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_PROTOCOL}] ${MODELPARAM_VALUE.C_AXI_PROTOCOL}
}

proc update_MODELPARAM_VALUE.C_AXI_ID_WIDTH { MODELPARAM_VALUE.C_AXI_ID_WIDTH PARAM_VALUE.C_AXI_ID_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_ID_WIDTH}] ${MODELPARAM_VALUE.C_AXI_ID_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_ADDR_WIDTH { MODELPARAM_VALUE.C_AXI_ADDR_WIDTH PARAM_VALUE.C_AXI_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_ADDR_WIDTH}] ${MODELPARAM_VALUE.C_AXI_ADDR_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_DATA_WIDTH { MODELPARAM_VALUE.C_AXI_DATA_WIDTH PARAM_VALUE.C_AXI_DATA_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_DATA_WIDTH}] ${MODELPARAM_VALUE.C_AXI_DATA_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS { MODELPARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS PARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS}] ${MODELPARAM_VALUE.C_AXI_SUPPORTS_USER_SIGNALS}
}

proc update_MODELPARAM_VALUE.C_AXI_AWUSER_WIDTH { MODELPARAM_VALUE.C_AXI_AWUSER_WIDTH PARAM_VALUE.C_AXI_AWUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_AWUSER_WIDTH}] ${MODELPARAM_VALUE.C_AXI_AWUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_ARUSER_WIDTH { MODELPARAM_VALUE.C_AXI_ARUSER_WIDTH PARAM_VALUE.C_AXI_ARUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_ARUSER_WIDTH}] ${MODELPARAM_VALUE.C_AXI_ARUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_WUSER_WIDTH { MODELPARAM_VALUE.C_AXI_WUSER_WIDTH PARAM_VALUE.C_AXI_WUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_WUSER_WIDTH}] ${MODELPARAM_VALUE.C_AXI_WUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_RUSER_WIDTH { MODELPARAM_VALUE.C_AXI_RUSER_WIDTH PARAM_VALUE.C_AXI_RUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_RUSER_WIDTH}] ${MODELPARAM_VALUE.C_AXI_RUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_AXI_BUSER_WIDTH { MODELPARAM_VALUE.C_AXI_BUSER_WIDTH PARAM_VALUE.C_AXI_BUSER_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_AXI_BUSER_WIDTH}] ${MODELPARAM_VALUE.C_AXI_BUSER_WIDTH}
}

proc update_MODELPARAM_VALUE.C_REG_CONFIG_AW { MODELPARAM_VALUE.C_REG_CONFIG_AW PARAM_VALUE.C_REG_CONFIG_AW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_REG_CONFIG_AW}] ${MODELPARAM_VALUE.C_REG_CONFIG_AW}
}

proc update_MODELPARAM_VALUE.C_REG_CONFIG_W { MODELPARAM_VALUE.C_REG_CONFIG_W PARAM_VALUE.C_REG_CONFIG_W } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_REG_CONFIG_W}] ${MODELPARAM_VALUE.C_REG_CONFIG_W}
}

proc update_MODELPARAM_VALUE.C_REG_CONFIG_B { MODELPARAM_VALUE.C_REG_CONFIG_B PARAM_VALUE.C_REG_CONFIG_B } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_REG_CONFIG_B}] ${MODELPARAM_VALUE.C_REG_CONFIG_B}
}

proc update_MODELPARAM_VALUE.C_REG_CONFIG_AR { MODELPARAM_VALUE.C_REG_CONFIG_AR PARAM_VALUE.C_REG_CONFIG_AR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_REG_CONFIG_AR}] ${MODELPARAM_VALUE.C_REG_CONFIG_AR}
}

proc update_MODELPARAM_VALUE.C_REG_CONFIG_R { MODELPARAM_VALUE.C_REG_CONFIG_R PARAM_VALUE.C_REG_CONFIG_R } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_REG_CONFIG_R}] ${MODELPARAM_VALUE.C_REG_CONFIG_R}
}

proc update_MODELPARAM_VALUE.C_RESERVE_MODE { MODELPARAM_VALUE.C_RESERVE_MODE PARAM_VALUE.C_RESERVE_MODE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_RESERVE_MODE}] ${MODELPARAM_VALUE.C_RESERVE_MODE}
}

proc update_MODELPARAM_VALUE.C_NUM_SLR_CROSSINGS { MODELPARAM_VALUE.C_NUM_SLR_CROSSINGS PARAM_VALUE.C_NUM_SLR_CROSSINGS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_NUM_SLR_CROSSINGS}] ${MODELPARAM_VALUE.C_NUM_SLR_CROSSINGS}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MASTER_AW { MODELPARAM_VALUE.C_PIPELINES_MASTER_AW PARAM_VALUE.C_PIPELINES_MASTER_AW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MASTER_AW}] ${MODELPARAM_VALUE.C_PIPELINES_MASTER_AW}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MASTER_W { MODELPARAM_VALUE.C_PIPELINES_MASTER_W PARAM_VALUE.C_PIPELINES_MASTER_W } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MASTER_W}] ${MODELPARAM_VALUE.C_PIPELINES_MASTER_W}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MASTER_B { MODELPARAM_VALUE.C_PIPELINES_MASTER_B PARAM_VALUE.C_PIPELINES_MASTER_B } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MASTER_B}] ${MODELPARAM_VALUE.C_PIPELINES_MASTER_B}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MASTER_AR { MODELPARAM_VALUE.C_PIPELINES_MASTER_AR PARAM_VALUE.C_PIPELINES_MASTER_AR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MASTER_AR}] ${MODELPARAM_VALUE.C_PIPELINES_MASTER_AR}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MASTER_R { MODELPARAM_VALUE.C_PIPELINES_MASTER_R PARAM_VALUE.C_PIPELINES_MASTER_R } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MASTER_R}] ${MODELPARAM_VALUE.C_PIPELINES_MASTER_R}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_SLAVE_AW { MODELPARAM_VALUE.C_PIPELINES_SLAVE_AW PARAM_VALUE.C_PIPELINES_SLAVE_AW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_SLAVE_AW}] ${MODELPARAM_VALUE.C_PIPELINES_SLAVE_AW}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_SLAVE_W { MODELPARAM_VALUE.C_PIPELINES_SLAVE_W PARAM_VALUE.C_PIPELINES_SLAVE_W } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_SLAVE_W}] ${MODELPARAM_VALUE.C_PIPELINES_SLAVE_W}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_SLAVE_B { MODELPARAM_VALUE.C_PIPELINES_SLAVE_B PARAM_VALUE.C_PIPELINES_SLAVE_B } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_SLAVE_B}] ${MODELPARAM_VALUE.C_PIPELINES_SLAVE_B}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_SLAVE_AR { MODELPARAM_VALUE.C_PIPELINES_SLAVE_AR PARAM_VALUE.C_PIPELINES_SLAVE_AR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_SLAVE_AR}] ${MODELPARAM_VALUE.C_PIPELINES_SLAVE_AR}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_SLAVE_R { MODELPARAM_VALUE.C_PIPELINES_SLAVE_R PARAM_VALUE.C_PIPELINES_SLAVE_R } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_SLAVE_R}] ${MODELPARAM_VALUE.C_PIPELINES_SLAVE_R}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MIDDLE_AW { MODELPARAM_VALUE.C_PIPELINES_MIDDLE_AW PARAM_VALUE.C_PIPELINES_MIDDLE_AW } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MIDDLE_AW}] ${MODELPARAM_VALUE.C_PIPELINES_MIDDLE_AW}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MIDDLE_W { MODELPARAM_VALUE.C_PIPELINES_MIDDLE_W PARAM_VALUE.C_PIPELINES_MIDDLE_W } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MIDDLE_W}] ${MODELPARAM_VALUE.C_PIPELINES_MIDDLE_W}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MIDDLE_B { MODELPARAM_VALUE.C_PIPELINES_MIDDLE_B PARAM_VALUE.C_PIPELINES_MIDDLE_B } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MIDDLE_B}] ${MODELPARAM_VALUE.C_PIPELINES_MIDDLE_B}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MIDDLE_AR { MODELPARAM_VALUE.C_PIPELINES_MIDDLE_AR PARAM_VALUE.C_PIPELINES_MIDDLE_AR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MIDDLE_AR}] ${MODELPARAM_VALUE.C_PIPELINES_MIDDLE_AR}
}

proc update_MODELPARAM_VALUE.C_PIPELINES_MIDDLE_R { MODELPARAM_VALUE.C_PIPELINES_MIDDLE_R PARAM_VALUE.C_PIPELINES_MIDDLE_R } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.C_PIPELINES_MIDDLE_R}] ${MODELPARAM_VALUE.C_PIPELINES_MIDDLE_R}
}

