transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+IP_clk  -L xpm -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.IP_clk xil_defaultlib.glbl

do {IP_clk.udo}

run 1000ns

endsim

quit -force
