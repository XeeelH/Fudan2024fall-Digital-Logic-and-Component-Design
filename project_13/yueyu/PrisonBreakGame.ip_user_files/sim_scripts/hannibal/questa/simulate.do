onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib hannibal_opt

do {wave.do}

view wave
view structure
view signals

do {hannibal.udo}

run -all

quit -force
