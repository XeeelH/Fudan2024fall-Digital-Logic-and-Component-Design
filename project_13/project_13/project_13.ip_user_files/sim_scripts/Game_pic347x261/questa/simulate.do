onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib Game_pic347x261_opt

do {wave.do}

view wave
view structure
view signals

do {Game_pic347x261.udo}

run -all

quit -force
