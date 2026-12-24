# Copyright (C) 2026  Altera Corporation. All rights reserved.
# Your use of Altera Corporation's design tools, logic functions 
# and other software and tools, and any partner logic 
# functions, and any output files from any of the foregoing 
# (including device programming or simulation files), and any 
# associated documentation or information are expressly subject 
# to the terms and conditions of the Altera Program License 
# Subscription Agreement, the Altera Quartus Prime License Agreement,
# the Altera IP License Agreement, or other applicable license
# agreement, including, without limitation, that your use is for
# the sole purpose of programming logic devices manufactured by
# Altera and sold by Altera or its authorized distributors.  Please
# refer to the Altera Software License Subscription Agreements 
# on the Quartus Prime software download page.

# Quartus Prime: Generate Tcl File for Project
# File: top.tcl
# Generated on: Mon Oct 12 21:11:38 2026

# Load Quartus Prime Tcl Project package
package require ::quartus::project

set need_to_close_project 0
set make_assignments 1

# Check that the right project is open
if {[is_project_open]} {
	if {[string compare $quartus(project) "top"]} {
		puts "Project top is not open"
		set make_assignments 0
	}
} else {
	# Only open if not already open
	if {[project_exists top]} {
		project_open -revision top top
	} else {
		project_new -revision top top
	}
	set need_to_close_project 1
}

# Make assignments
if {$make_assignments} {
	set_global_assignment -name TOP_LEVEL_ENTITY top
	set_global_assignment -name ORIGINAL_QUARTUS_VERSION 23.4.0
	set_global_assignment -name PROJECT_CREATION_TIME_DATE "03:11:18  OCTOBER 15, 2023"
	set_global_assignment -name LAST_QUARTUS_VERSION "26.3.1 Pro Edition"
	set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files
	set_global_assignment -name DEVICE AGFB014R24B2E2V
	set_global_assignment -name FAMILY "Agilex 7"
	set_global_assignment -name EDA_TIME_SCALE "1 ps" -section_id eda_simulation
	set_global_assignment -name EDA_OUTPUT_DATA_FORMAT "VERILOG HDL" -section_id eda_simulation
	set_global_assignment -name VERILOG_MACRO "ALTERA_EMIF_ENABLE_ISSP=1"
	set_global_assignment -name MIN_CORE_JUNCTION_TEMP 0
	set_global_assignment -name MAX_CORE_JUNCTION_TEMP 100
	set_global_assignment -name ACTIVE_SERIAL_CLOCK AS_FREQ_115MHZ_IOSC
	set_global_assignment -name PWRMGT_SLAVE_DEVICE_TYPE LTM4677
	set_global_assignment -name USE_CONF_DONE SDM_IO16
	set_global_assignment -name USE_INIT_DONE SDM_IO0
	set_global_assignment -name USE_CVP_CONFDONE SDM_IO10
	set_global_assignment -name VID_OPERATION_MODE "PMBUS MASTER"
	set_global_assignment -name USE_PWRMGT_SCL SDM_IO14
	set_global_assignment -name USE_PWRMGT_SDA SDM_IO11
	set_global_assignment -name PWRMGT_BUS_SPEED_MODE "100 KHZ"
	set_global_assignment -name ERROR_CHECK_FREQUENCY_DIVISOR 256
	set_global_assignment -name PWRMGT_SLAVE_DEVICE0_ADDRESS 47
	set_global_assignment -name PWRMGT_SLAVE_DEVICE1_ADDRESS 00
	set_global_assignment -name PWRMGT_SLAVE_DEVICE2_ADDRESS 00
	set_global_assignment -name PWRMGT_SLAVE_DEVICE3_ADDRESS 00
	set_global_assignment -name PWRMGT_SLAVE_DEVICE4_ADDRESS 00
	set_global_assignment -name PWRMGT_SLAVE_DEVICE5_ADDRESS 00
	set_global_assignment -name PWRMGT_SLAVE_DEVICE6_ADDRESS 00
	set_global_assignment -name PWRMGT_TRANSLATED_VOLTAGE_VALUE_UNIT VOLTS
	set_global_assignment -name PWRMGT_PAGE_COMMAND_ENABLE OFF
	set_global_assignment -name PWRMGT_DIRECT_FORMAT_COEFFICIENT_M 1
	set_global_assignment -name PWRMGT_VOLTAGE_OUTPUT_FORMAT "LINEAR FORMAT"
	set_global_assignment -name PWRMGT_LINEAR_FORMAT_N "-13"
	set_global_assignment -name BOARD "Agilex 7 FPGA F-Series Development Kit (P-Tile and E-Tile) DK-DEV-AGF014EB"
	set_global_assignment -name ENABLE_SIGNALTAP ON
	set_global_assignment -name USE_SIGNALTAP_FILE stp1.stp
	set_global_assignment -name POWER_APPLY_THERMAL_MARGIN ADDITIONAL
	set_global_assignment -name IP_SEARCH_PATHS "**/*; ip/**/*"
	set_global_assignment -name FLOW_ENABLE_HYPER_RETIMER_FAST_FORWARD ON
	set_global_assignment -name HYPER_RETIMER_FAST_FORWARD_ADD_PIPELINING_MAX 1
	set_global_assignment -name SDC_FILE top.sdc
	set_global_assignment -name VERILOG_FILE top.v
	set_global_assignment -name SIGNALTAP_FILE stp1.stp
	set_global_assignment -name IP_FILE reset_release.ip
	set_global_assignment -name IP_FILE iopll.ip
	set_global_assignment -name VDS_FILE src/vds/qsys_agent/qsys_agent.vds -tag "vds::qsys_agent"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_agent/ip/qsys_agent_clock_in.ip -tag "vds::qsys_agent"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_agent/ip/qsys_agent_i2cslave_to_avlmm_bridge_0.ip -tag "vds::qsys_agent"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_agent/ip/qsys_agent_intel_onchip_memory_1.ip -tag "vds::qsys_agent"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_agent/ip/qsys_agent_master_0.ip -tag "vds::qsys_agent"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_agent/ip/qsys_agent_reset_bridge_0.ip -tag "vds::qsys_agent"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_agent/ip/qsys_agent_spi_slave_to_avalon_mm_master_bridge_0.ip -tag "vds::qsys_agent"
	set_global_assignment -name VDS_FILE src/vds/qsys_top/qsys_top.vds -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_clock_in.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_emif_cal_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_emif_fm_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_i2c_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_intel_niosv_g_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_jtag_uart_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_msgdma_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_intel_onchip_memory_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_intel_onchip_memory_2.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_intel_onchip_memory_1.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_pio_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_pio_1.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_reset_bridge_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_s10_mailbox_client_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_spi_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_sysid_qsys_0.ip -tag "vds::qsys_top"
	set_global_assignment -name VDS_IP_FILE src/vds/qsys_top/ip/qsys_top_timer_0.ip -tag "vds::qsys_top"
	set_location_assignment PIN_CU24 -to clk
	set_instance_assignment -name IO_STANDARD "TRUE DIFFERENTIAL SIGNALING" -to clk -entity top
	set_location_assignment PIN_F23 -to scl_wire
	set_location_assignment PIN_D19 -to sda_wire
	set_instance_assignment -name IO_STANDARD "1.2 V" -to scl_wire -entity top
	set_instance_assignment -name IO_STANDARD "1.2 V" -to sda_wire -entity top
	set_location_assignment PIN_B31 -to user_led[0]
	set_instance_assignment -name IO_STANDARD "1.2 V" -to user_led[0] -entity top
	set_location_assignment PIN_D31 -to user_led[1]
	set_instance_assignment -name IO_STANDARD "1.2 V" -to user_led[1] -entity top
	set_location_assignment PIN_A30 -to user_led[2]
	set_instance_assignment -name IO_STANDARD "1.2 V" -to user_led[2] -entity top
	set_location_assignment PIN_C30 -to user_led[3]
	set_instance_assignment -name IO_STANDARD "1.2 V" -to user_led[3] -entity top
	set_location_assignment PIN_CL32 -to emif_mem_0_mem_act_n
	set_location_assignment PIN_CG42 -to emif_mem_0_mem_alert_n
	set_location_assignment PIN_CM35 -to emif_mem_0_mem_ck
	set_location_assignment PIN_CN34 -to emif_mem_0_mem_cke
	set_location_assignment PIN_CN32 -to emif_mem_0_mem_cs_n
	set_location_assignment PIN_CM33 -to emif_mem_0_mem_odt
	set_location_assignment PIN_CL36 -to emif_mem_0_mem_par
	set_location_assignment PIN_CK31 -to emif_mem_0_mem_reset_n
	set_location_assignment PIN_CM39 -to emif_oct_0_oct_rzqin
	set_location_assignment PIN_CN38 -to ref_clk_0_clk
	set_location_assignment PIN_CH31 -to emif_mem_0_mem_a[0]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[0] -entity top
	set_location_assignment PIN_CF31 -to emif_mem_0_mem_a[1]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[1] -entity top
	set_location_assignment PIN_CG32 -to emif_mem_0_mem_a[2]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[2] -entity top
	set_location_assignment PIN_CE32 -to emif_mem_0_mem_a[3]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[3] -entity top
	set_location_assignment PIN_CH33 -to emif_mem_0_mem_a[4]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[4] -entity top
	set_location_assignment PIN_CF33 -to emif_mem_0_mem_a[5]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[5] -entity top
	set_location_assignment PIN_CG34 -to emif_mem_0_mem_a[6]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[6] -entity top
	set_location_assignment PIN_CE34 -to emif_mem_0_mem_a[7]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[7] -entity top
	set_location_assignment PIN_CH35 -to emif_mem_0_mem_a[8]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[8] -entity top
	set_location_assignment PIN_CF35 -to emif_mem_0_mem_a[9]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[9] -entity top
	set_location_assignment PIN_CG36 -to emif_mem_0_mem_a[10]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[10] -entity top
	set_location_assignment PIN_CE36 -to emif_mem_0_mem_a[11]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[11] -entity top
	set_location_assignment PIN_CK39 -to emif_mem_0_mem_a[12]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[12] -entity top
	set_location_assignment PIN_CN40 -to emif_mem_0_mem_a[13]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[13] -entity top
	set_location_assignment PIN_CL40 -to emif_mem_0_mem_a[14]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[14] -entity top
	set_location_assignment PIN_CM41 -to emif_mem_0_mem_a[15]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[15] -entity top
	set_location_assignment PIN_CK41 -to emif_mem_0_mem_a[16]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_a[16] -entity top
	set_location_assignment PIN_CL42 -to emif_mem_0_mem_ba[0]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_ba[0] -entity top
	set_location_assignment PIN_CM43 -to emif_mem_0_mem_ba[1]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_ba[1] -entity top
	set_location_assignment PIN_CK43 -to emif_mem_0_mem_bg[0]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_bg[0] -entity top
	set_location_assignment PIN_CM31 -to emif_mem_0_mem_bg[1]
	set_instance_assignment -name IO_STANDARD "SSTL-12" -to emif_mem_0_mem_bg[1] -entity top
	set_location_assignment PIN_CU54 -to emif_mem_0_mem_dqs[0]
	set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to emif_mem_0_mem_dqs[0] -entity top
	set_location_assignment PIN_DC54 -to emif_mem_0_mem_dqs[1]
	set_instance_assignment -name IO_STANDARD "DIFFERENTIAL 1.2-V POD" -to emif_mem_0_mem_dqs[1] -entity top
	set_location_assignment PIN_CU56 -to emif_mem_0_mem_dq[0]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[0] -entity top
	set_location_assignment PIN_CU52 -to emif_mem_0_mem_dq[1]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[1] -entity top
	set_location_assignment PIN_CR56 -to emif_mem_0_mem_dq[2]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[2] -entity top
	set_location_assignment PIN_CR52 -to emif_mem_0_mem_dq[3]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[3] -entity top
	set_location_assignment PIN_CV53 -to emif_mem_0_mem_dq[4]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[4] -entity top
	set_location_assignment PIN_CT53 -to emif_mem_0_mem_dq[5]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[5] -entity top
	set_location_assignment PIN_CV57 -to emif_mem_0_mem_dq[6]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[6] -entity top
	set_location_assignment PIN_CT57 -to emif_mem_0_mem_dq[7]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[7] -entity top
	set_location_assignment PIN_DC52 -to emif_mem_0_mem_dq[8]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[8] -entity top
	set_location_assignment PIN_DA52 -to emif_mem_0_mem_dq[9]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[9] -entity top
	set_location_assignment PIN_DB53 -to emif_mem_0_mem_dq[10]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[10] -entity top
	set_location_assignment PIN_DC56 -to emif_mem_0_mem_dq[11]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[11] -entity top
	set_location_assignment PIN_CY57 -to emif_mem_0_mem_dq[12]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[12] -entity top
	set_location_assignment PIN_DA56 -to emif_mem_0_mem_dq[13]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[13] -entity top
	set_location_assignment PIN_CY53 -to emif_mem_0_mem_dq[14]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[14] -entity top
	set_location_assignment PIN_DB57 -to emif_mem_0_mem_dq[15]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dq[15] -entity top
	set_location_assignment PIN_CV55 -to emif_mem_0_mem_dbi[0]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dbi[0] -entity top
	set_location_assignment PIN_DB55 -to emif_mem_0_mem_dbi[1]
	set_instance_assignment -name IO_STANDARD "1.2-V POD" -to emif_mem_0_mem_dbi[1] -entity top

	# Commit assignments
	export_assignments

	# Close project
	if {$need_to_close_project} {
		project_close
	}
}
