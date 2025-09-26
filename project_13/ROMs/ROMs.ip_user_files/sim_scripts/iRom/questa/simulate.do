onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib iRom_opt

do {wave.do}

view wave
view structure
view signals

do {iRom.udo}

run -all

quit -force
