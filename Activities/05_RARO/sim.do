# Uso: vsim -do sim.do   (desde esta carpeta)
# Carga memrom, memram y mem_instrucciones con rutas relativas.
# La tabla de resultados se imprime en la consola (Transcript).
catch {quit -sim}
vlib work
vlog *.v
vsim -onfinish stop work.RARO_SUPREME_TB

add wave -radix unsigned sim:/RARO_SUPREME_TB/selector
add wave -radix binary sim:/RARO_SUPREME_TB/instruccion
add wave -radix hex sim:/RARO_SUPREME_TB/DD
add wave sim:/RARO_SUPREME_TB/ZF

run -all
wave zoom full
