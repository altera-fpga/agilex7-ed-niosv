load_package vds
# project_new top
# 
# Info: Current script was exported with Quartus Prime Pro Release 26.3.1 Build 44
# 
regexp {[\.0-9]+} $quartus(version) import_release
if {$import_release != "26.3.1"} {
	post_message -type error "Cannot import script exported from Quartus Prime Pro version \"26.3.1 Build 44\" into current release \"$import_release\".\n\tOpen, upgrade, and validate the original system in VDS to ensure design correctness."
	return
}
proc get_current_hier {} {
set current_hier [vds::get_current_hier]
if {$current_hier == "|"} {
	set current_hier ""
}
return $current_hier
}

project_open top


vds::create_system qsys_agent -force
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {125000000}  } -vlnv altera.com:ip:altera_clock_bridge: clock_in
vds::create_cell -properties { parameters:BYTE_ADDRESSING {4}  } -vlnv altera.com:ip:altera_i2cslave_to_avlmm_bridge: i2cslave_to_avlmm_bridge_0
vds::create_cell -properties { parameters:initMemContent {false}  } -vlnv altera.com:ip:intel_onchip_memory: intel_onchip_memory_1
vds::create_cell -vlnv altera.com:ip:altera_jtag_avalon_master:19.1 master_0
vds::create_cell -vlnv altera.com:ip:altera_reset_bridge: reset_bridge_0
vds::create_cell -vlnv altera.com:ip:spi_slave_to_avalon_mm_master_bridge: spi_slave_to_avalon_mm_master_bridge_0
vds::connect_interface_net -dest intel_onchip_memory_1|s1 -src i2cslave_to_avlmm_bridge_0|avalon_master
vds::assign_base_address -connection i2cslave_to_avlmm_bridge_0.avalon_master/intel_onchip_memory_1.s1 0x0000
vds::connect_interface_net -dest intel_onchip_memory_1|s1 -src spi_slave_to_avalon_mm_master_bridge_0|avalon_master
vds::assign_base_address -connection spi_slave_to_avalon_mm_master_bridge_0.avalon_master/intel_onchip_memory_1.s1 0x0000
vds::connect_interface_net -dest intel_onchip_memory_1|s1 -src master_0|master
vds::assign_base_address -connection master_0.master/intel_onchip_memory_1.s1 0x0000
vds::export_interface_pin i2cslave_to_avlmm_bridge_0|conduit_end i2cslave_to_avlmm_bridge_0_conduit_end
vds::export_interface_pin spi_slave_to_avalon_mm_master_bridge_0|export_0 spi_slave_to_avalon_mm_master_bridge_0_export_0
vds::export_pin clock_in|in_clk clk
vds::connect_net -src clock_in|out_clk -dest master_0|clk
vds::connect_net -src clock_in|out_clk -dest reset_bridge_0|clk
vds::connect_net -src clock_in|out_clk -dest spi_slave_to_avalon_mm_master_bridge_0|clk
vds::connect_net -src clock_in|out_clk -dest intel_onchip_memory_1|clk1
vds::connect_net -src clock_in|out_clk -dest i2cslave_to_avlmm_bridge_0|clock
vds::export_pin reset_bridge_0|in_reset reset_agent
vds::connect_net -src reset_bridge_0|out_reset -dest master_0|clk_reset
vds::connect_net -src reset_bridge_0|out_reset -dest i2cslave_to_avlmm_bridge_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest intel_onchip_memory_1|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest spi_slave_to_avalon_mm_master_bridge_0|reset_n
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } i2cslave_to_avlmm_bridge_0.avalon_master
vds::validate_system
vds::save_system qsys_agent
vds::close_system qsys_agent

post_message "Script completed successfully."

load_package vds
# project_new top
# 
# Info: Current script was exported with Quartus Prime Pro Release 26.3.1 Build 44
# 
regexp {[\.0-9]+} $quartus(version) import_release
if {$import_release != "26.3.1"} {
	post_message -type error "Cannot import script exported from Quartus Prime Pro version \"26.3.1 Build 44\" into current release \"$import_release\".\n\tOpen, upgrade, and validate the original system in VDS to ensure design correctness."
	return
}
proc get_current_hier {} {
set current_hier [vds::get_current_hier]
if {$current_hier == "|"} {
	set current_hier ""
}
return $current_hier
}

vds::create_system qsys_top -force
vds::create_cell -properties { parameters:EXPLICIT_CLOCK_RATE {125000000}  } -vlnv altera.com:ip:altera_clock_bridge: clock_in
vds::create_cell -properties { parameters:DIAG_EXPORT_SEQ_AVALON_SLAVE {CAL_DEBUG_EXPORT_MODE_JTAG} parameters:DIAG_SIM_CAL_MODE_ENUM {SIM_CAL_MODE_FULL}  } -vlnv altera.com:ip:altera_emif_cal: emif_cal_0
vds::create_cell -properties { parameters:BOARD_DDR4_IS_SKEW_WITHIN_DQS_DESKEWED {true} parameters:MEM_DDR4_ALERT_N_PLACEMENT_ENUM {DDR4_ALERT_N_PLACEMENT_FM_LANE3} parameters:MEM_DDR4_DQ_WIDTH {16} parameters:MEM_DDR4_FORMAT_ENUM {MEM_FORMAT_RDIMM} parameters:MEM_DDR4_ROW_ADDR_WIDTH {16} parameters:MEM_DDR4_SPEEDBIN_ENUM {DDR4_SPEEDBIN_2666} parameters:MEM_DDR4_TCL {21} parameters:MEM_DDR4_WTCL {16} parameters:PHY_DDR4_DEFAULT_REF_CLK_FREQ {false} parameters:PHY_DDR4_USER_REF_CLK_FREQ_MHZ {33.333}  } -vlnv altera.com:ip:altera_emif_fm: emif_fm_0
vds::create_cell -properties { parameters:FIFO_DEPTH {64}  } -vlnv altera.com:ip:altera_avalon_i2c: i2c_0
vds::create_cell -properties { parameters:peripheralRegionABase {589824} parameters:peripheralRegionASize {65536} parameters:resetSlave {ocm_boot_niosv.axi_s1}  } -vlnv altera.com:ip:intel_niosv_g: intel_niosv_g_0
vds::create_cell -vlnv altera.com:ip:altera_avalon_jtag_uart: jtag_uart_0
vds::create_cell -vlnv altera.com:ip:altera_msgdma: msgdma_0
vds::create_cell -properties { parameters:idWidth {3} parameters:initMemContent {false} parameters:interfaceType {1} parameters:memorySize {524288}  } -vlnv altera.com:ip:intel_onchip_memory: ocm_boot_niosv
vds::create_cell -properties { parameters:initMemContent {false} parameters:memorySize {1048576}  } -vlnv altera.com:ip:intel_onchip_memory: ocm_read_dma_write
vds::create_cell -properties { parameters:initMemContent {false} parameters:memorySize {1048576}  } -vlnv altera.com:ip:intel_onchip_memory: ocm_write_dma_read
vds::create_cell -properties { parameters:width {4}  } -vlnv altera.com:ip:altera_avalon_pio: pio_0
vds::create_cell -properties { parameters:direction {Input} parameters:width {4}  } -vlnv altera.com:ip:altera_avalon_pio: pio_1
vds::create_cell -vlnv altera.com:ip:altera_reset_bridge: reset_bridge_0
vds::create_cell -vlnv altera.com:ip:altera_s10_mailbox_client: s10_mailbox_client_0
vds::create_cell -properties { parameters:clockPhase {1}  } -vlnv altera.com:ip:altera_avalon_spi: spi_0
vds::create_cell -properties { parameters:id {165}  } -vlnv altera.com:ip:altera_avalon_sysid_qsys: sysid_qsys_0
vds::create_cell -properties { parameters:period {1000} parameters:resetOutput {true} parameters:timeoutPulseOutput {true}  } -vlnv altera.com:ip:altera_avalon_timer: timer_0
vds::connect_interface_net -dest emif_cal_0|emif_calbus_0 -src emif_fm_0|emif_calbus
vds::connect_interface_net -dest emif_fm_0|ctrl_amm_0 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/emif_fm_0.ctrl_amm_0 0x80000000
vds::connect_interface_net -dest i2c_0|interrupt_sender -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/i2c_0.interrupt_sender 0
vds::connect_interface_net -dest i2c_0|csr -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/i2c_0.csr 0x00090080
vds::connect_interface_net -dest msgdma_0|csr_irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/msgdma_0.csr_irq 3
vds::connect_interface_net -dest jtag_uart_0|irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/jtag_uart_0.irq 2
vds::connect_interface_net -dest s10_mailbox_client_0|irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/s10_mailbox_client_0.irq 1
vds::connect_interface_net -dest spi_0|irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/spi_0.irq 4
vds::connect_interface_net -dest timer_0|irq -src intel_niosv_g_0|platform_irq_rx
vds::set_interrupt_irq -connection intel_niosv_g_0.platform_irq_rx/timer_0.irq 5
vds::connect_interface_net -dest ocm_boot_niosv|axi_s1 -src intel_niosv_g_0|instruction_manager
vds::assign_base_address -connection intel_niosv_g_0.instruction_manager/ocm_boot_niosv.axi_s1 0x0000
vds::connect_interface_net -dest intel_niosv_g_0|dm_agent -src intel_niosv_g_0|instruction_manager
vds::assign_base_address -connection intel_niosv_g_0.instruction_manager/intel_niosv_g_0.dm_agent 0x00080000
vds::connect_interface_net -dest jtag_uart_0|avalon_jtag_slave -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/jtag_uart_0.avalon_jtag_slave 0x00090158
vds::connect_interface_net -dest s10_mailbox_client_0|avmm -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/s10_mailbox_client_0.avmm 0x00090000
vds::connect_interface_net -dest ocm_boot_niosv|axi_s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/ocm_boot_niosv.axi_s1 0x0000
vds::connect_interface_net -dest sysid_qsys_0|control_slave -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/sysid_qsys_0.control_slave 0x00090150
vds::connect_interface_net -dest msgdma_0|csr -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/msgdma_0.csr 0x00090100
vds::connect_interface_net -dest msgdma_0|descriptor_slave -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/msgdma_0.descriptor_slave 0x00090140
vds::connect_interface_net -dest intel_niosv_g_0|dm_agent -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/intel_niosv_g_0.dm_agent 0x00080000
vds::connect_interface_net -dest ocm_read_dma_write|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/ocm_read_dma_write.s1 0x00200000
vds::connect_interface_net -dest ocm_write_dma_read|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/ocm_write_dma_read.s1 0x00100000
vds::connect_interface_net -dest pio_0|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/pio_0.s1 0x00090130
vds::connect_interface_net -dest pio_1|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/pio_1.s1 0x00090120
vds::connect_interface_net -dest timer_0|s1 -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/timer_0.s1 0x000900e0
vds::connect_interface_net -dest spi_0|spi_control_port -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/spi_0.spi_control_port 0x000900c0
vds::connect_interface_net -dest intel_niosv_g_0|timer_sw_agent -src intel_niosv_g_0|data_manager
vds::assign_base_address -connection intel_niosv_g_0.data_manager/intel_niosv_g_0.timer_sw_agent 0x00090040
vds::connect_interface_net -dest ocm_read_dma_write|s1 -src msgdma_0|mm_read
vds::assign_base_address -connection msgdma_0.mm_read/ocm_read_dma_write.s1 0x00200000
vds::connect_interface_net -dest ocm_write_dma_read|s1 -src msgdma_0|mm_write
vds::assign_base_address -connection msgdma_0.mm_write/ocm_write_dma_read.s1 0x00100000
vds::export_interface_pin emif_fm_0|mem emif_fm_0_mem
vds::export_interface_pin i2c_0|i2c_serial i2c_0_i2c_serial
vds::export_interface_pin spi_0|external spi_0_external
vds::export_pin clock_in|in_clk clk
vds::connect_net -src clock_in|out_clk -dest emif_cal_0|cal_debug_clk
vds::connect_net -src clock_in|out_clk -dest intel_niosv_g_0|clk
vds::connect_net -src clock_in|out_clk -dest jtag_uart_0|clk
vds::connect_net -src clock_in|out_clk -dest pio_0|clk
vds::connect_net -src clock_in|out_clk -dest pio_1|clk
vds::connect_net -src clock_in|out_clk -dest reset_bridge_0|clk
vds::connect_net -src clock_in|out_clk -dest spi_0|clk
vds::connect_net -src clock_in|out_clk -dest sysid_qsys_0|clk
vds::connect_net -src clock_in|out_clk -dest timer_0|clk
vds::connect_net -src clock_in|out_clk -dest ocm_boot_niosv|clk1
vds::connect_net -src clock_in|out_clk -dest ocm_read_dma_write|clk1
vds::connect_net -src clock_in|out_clk -dest ocm_write_dma_read|clk1
vds::connect_net -src clock_in|out_clk -dest i2c_0|clock
vds::connect_net -src clock_in|out_clk -dest msgdma_0|clock
vds::connect_net -src clock_in|out_clk -dest s10_mailbox_client_0|in_clk
vds::connect_net -src emif_cal_0|emif_calbus_clk -dest emif_fm_0|emif_calbus_clk
vds::connect_net -src emif_fm_0|emif_usr_reset_n -dest emif_cal_0|cal_debug_reset_n
vds::export_pin emif_fm_0|oct emif_fm_0_oct
vds::export_pin emif_fm_0|pll_ref_clk emif_fm_0_pll_ref_clk
vds::export_pin pio_0|external_connection pio_0_external_connection
vds::export_pin pio_1|external_connection pio_1_external_connection
vds::connect_net -src reset_bridge_0|out_reset -dest s10_mailbox_client_0|in_reset
vds::connect_net -src reset_bridge_0|out_reset -dest intel_niosv_g_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest jtag_uart_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest pio_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest pio_1|reset
vds::connect_net -src reset_bridge_0|out_reset -dest spi_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest sysid_qsys_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest timer_0|reset
vds::connect_net -src reset_bridge_0|out_reset -dest ocm_boot_niosv|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest ocm_read_dma_write|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest ocm_write_dma_read|reset1
vds::connect_net -src reset_bridge_0|out_reset -dest msgdma_0|reset_n
vds::connect_net -src reset_bridge_0|out_reset -dest i2c_0|reset_sink
vds::export_pin reset_bridge_0|in_reset reset_top
vds::set_domain_properties {qsys_mm.burstAdapterImplementation GENERIC_CONVERTER qsys_mm.clockCrossingAdapter HANDSHAKE qsys_mm.enableAllPipelines FALSE qsys_mm.enableEccProtection FALSE qsys_mm.enableInstrumentation FALSE qsys_mm.enableOutOfOrderSupport FALSE qsys_mm.fifoDepth 8 qsys_mm.insertDefaultSlave FALSE qsys_mm.interconnectResetSource DEFAULT qsys_mm.maxAdditionalLatency 1 qsys_mm.optimizeRdFifoSize FALSE qsys_mm.piplineType PIPELINE_STAGE qsys_mm.responseFifoType REGISTER_BASED qsys_mm.splitCommandsFor4KBoundary FALSE qsys_mm.syncResets TRUE qsys_mm.widthAdapterImplementation GENERIC_CONVERTER } intel_niosv_g_0.data_manager
vds::validate_system
vds::save_system qsys_top

post_message "Script completed successfully."
