# Uso: vsim -do sim.do   (desde esta carpeta)
catch {quit -sim}
vlib work
vlog *.v
vsim work.Mux6_1_TB

add wave -radix unsigned sim:/Mux6_1_TB/Sel_tb
add wave -radix unsigned sim:/Mux6_1_TB/A_tb
add wave -radix unsigned sim:/Mux6_1_TB/B_tb
add wave -radix unsigned sim:/Mux6_1_TB/C_tb
add wave -radix unsigned sim:/Mux6_1_TB/D_tb
add wave -radix unsigned sim:/Mux6_1_TB/R_tb
add wave sim:/Mux6_1_TB/en_tb

run -all
wave zoom full
