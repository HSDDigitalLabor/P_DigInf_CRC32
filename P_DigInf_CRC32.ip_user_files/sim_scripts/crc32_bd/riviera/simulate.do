transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+crc32_bd  -L xil_defaultlib -L xilinx_vip -L xpm -L lib_cdc_v1_0_3 -L proc_sys_reset_v5_0_16 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.crc32_bd xil_defaultlib.glbl

do {crc32_bd.udo}

run 1000ns

endsim

quit -force
