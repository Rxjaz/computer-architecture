# Uso: vsim -do sim.do   (desde esta carpeta)
# No hay testbench: se aplican las 4 combinaciones de A y B con force.
catch {quit -sim}
vlib work
vlog *.v
vsim work.Compuertas

add wave sim:/Compuertas/*

force A 0; force B 0; run 10
force A 0; force B 1; run 10
force A 1; force B 0; run 10
force A 1; force B 1; run 10
wave zoom full
