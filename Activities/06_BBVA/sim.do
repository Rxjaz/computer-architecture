# Uso: vsim -do sim.do           -> BBVA_TB (banco de registros + ALU)
#      vsim -do "do sim.do BR_TB" -> BR_TB   (solo el banco de registros)
# Carga el archivo data con ruta relativa.
if {$argc > 0} {set tb $1} else {set tb BBVA_TB}

catch {quit -sim}
vlib work
vlog *.v
vsim work.$tb

add wave -radix hex sim:/$tb/*

run -all
wave zoom full
