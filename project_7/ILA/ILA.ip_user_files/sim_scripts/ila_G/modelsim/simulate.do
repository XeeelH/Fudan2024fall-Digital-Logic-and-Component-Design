onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -t 1ps -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.ila_G xil_defaultlib.glbl

do {wave.do}

view wave
view structure
view signals

do {ila_G.udo}

run -all

quit -force
