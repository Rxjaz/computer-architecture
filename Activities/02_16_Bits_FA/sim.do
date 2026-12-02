# Uso: vsim -do sim.do            -> Mario_TB  (sumador completo de 1 bit, FA)
#      vsim -do "do sim.do Raul_TB"   -> Raul_TB   (sumador de 4 bits, S4B)
#      vsim -do "do sim.do Victor_TB" -> Victor_TB (sumador de 16 bits, S16B)
if {$argc > 0} {set tb $1} else {set tb Mario_TB}

catch {quit -sim}
vlib work
vlog *.v
vsim work.$tb

add wave -radix unsigned sim:/$tb/*

run -all
wave zoom full
