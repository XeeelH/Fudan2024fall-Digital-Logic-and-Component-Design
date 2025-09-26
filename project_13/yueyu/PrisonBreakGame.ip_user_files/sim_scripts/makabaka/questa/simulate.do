onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib makabaka_opt

do {wave.do}

view wave
view structure
view signals

do {makabaka.udo}

run -all

quit -force
