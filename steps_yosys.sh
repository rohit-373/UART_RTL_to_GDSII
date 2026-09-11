yosys

read_liberty -lib ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lib/sky130_fd_sc_hs__tt_025C_1v80.lib

read_verilog uart_tx.v

synth -top uart_tx

dfflibmap -liberty ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lib/sky130_fd_sc_hs__tt_025C_1v80.lib

abc -liberty ~/OpenROAD-flow-scripts/flow/platforms/sky130hs/lib/sky130_fd_sc_hs__tt_025C_1v80.lib

write_verilog uart_tx_netlist.v

write_json uart_tx_netlist.json