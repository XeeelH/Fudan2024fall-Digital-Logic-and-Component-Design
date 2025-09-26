onbreak {quit -f}
onerror {quit -f}

vsim -t 1ps -lib xil_defaultlib Game_pic320x320_opt

do {wave.do}

view wave
view structure
view signals

do {Game_pic320x320.udo}

run -all

quit -force
