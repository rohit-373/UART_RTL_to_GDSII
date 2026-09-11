openroad -gui

read_verilog uart_tx_netlist.v

read_lef ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lef/sky130_fd_sc_hs.tlef
read_lef ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lef/sky130_fd_sc_hs_merged.lef
read_liberty ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lib/sky130_fd_sc_hs__tt_025C_1v80.lib

link_design uart_tx
initialize_floorplan -die_area {0 0 90 90} -core_area {10 10 80 80} -site "unit"

source ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/make_tracks.tcl

set_io_pin_constraint -pin_names {data_in[0] data_in[1] data_in[2] data_in[3] data_in[4] data_in[5] data_in[6] data_in[7] start clk} -region left:*
set_io_pin_constraint -pin_names {rst} -region bottom:*
set_io_pin_constraint -pin_names {tx done} -region right:*

set_io_pin_constraint -pin_names {rx clk} -region left:*
set_io_pin_constraint -pin_names {rst} -region bottom:*
set_io_pin_constraint -pin_names {data_out[0] data_out[1] data_out[2] data_out[3] data_out[4] data_out[5] data_out[6] data_out[7] done} -region right:*

place_pins -hor_layers 6 -ver_layers 8

global_placement -density 0.9
detailed_placement
create_clock -name clk -period 10 [get_ports clk]
clock_tree_synthesis
detailed_placement
global_route
detailed_route

write_def uart_tx_pnr.def


read_lef ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lef/sky130_fd_sc_hs.tlef
read_lef ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lef/sky130_fd_sc_hs_merged.lef
read_liberty ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lib/sky130_fd_sc_hs__tt_025C_1v80.lib

read_def uart_tx_pnr.def
report_design_area
report_power