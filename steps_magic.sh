magic -dnull -noconsole -T /home/rohit/open_pdks/sky130/sky130A/libs.tech/magic/sky130A.tech

lef read /home/rohit/OpenROAD-flow-scripts/flow/platforms/sky130hs/lef/sky130_fd_sc_hs.tlef
lef read /home/rohit/OpenROAD-flow-scripts/flow/platforms/sky130hs/lef/sky130_fd_sc_hs_merged.lef

gds readonly true
gds rescale false

gds read ~/open_pdks/sky130/sky130A/libs.ref/sky130_fd_sc_hs/gds/sky130_fd_sc_hs.gds

def read uart_tx_placed.def

load uart_tx

select top cell
expand

gds write uart_tx.gds

quit -noprompt

gds read uart_tx.gds

drc check
drc count total