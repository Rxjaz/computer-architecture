# Uso: vsim -do sim.do   (desde esta carpeta)
catch {quit -sim}
vlib work
vlog *.v
vsim work.MIPSALU_TB

add wave -radix decimal sim:/MIPSALU_TB/A_tb
add wave -radix decimal sim:/MIPSALU_TB/B_tb
add wave -radix unsigned sim:/MIPSALU_TB/ALUctrl_tb
add wave -radix decimal sim:/MIPSALU_TB/ALUout_tb
add wave sim:/MIPSALU_TB/ZF_tb

run -all
wave zoom full
