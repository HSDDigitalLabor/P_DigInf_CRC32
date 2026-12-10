transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/xil_defaultlib
vlib activehdl/lib_cdc_v1_0_3
vlib activehdl/proc_sys_reset_v5_0_16

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap xil_defaultlib activehdl/xil_defaultlib
vmap lib_cdc_v1_0_3 activehdl/lib_cdc_v1_0_3
vmap proc_sys_reset_v5_0_16 activehdl/proc_sys_reset_v5_0_16

vlog -work xilinx_vip  -sv2k12 "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/Xilinx/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/3cbc" "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/ec67/hdl" "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/86fe/hdl" "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/814a/hdl/verilog" "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/1017/hdl/verilog" "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/52c0/hdl/verilog" "+incdir+../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/2276/hdl/verilog" "+incdir+C:/Xilinx/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l lib_cdc_v1_0_3 -l proc_sys_reset_v5_0_16 \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"C:/Xilinx/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  \
"c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_blk_mem_gen_0_0/crc32_bd_blk_mem_gen_0_0_sim_netlist.vhdl" \
"c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_clk_wiz_0_0/crc32_bd_clk_wiz_0_0_sim_netlist.vhdl" \

vcom -work lib_cdc_v1_0_3 -93  \
"../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/2a4f/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_16 -93  \
"../../../../P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ipshared/0831/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  \
"../../../bd/crc32_bd/ip/crc32_bd_proc_sys_reset_0_0/sim/crc32_bd_proc_sys_reset_0_0.vhd" \
"../../../bd/crc32_bd/ip/crc32_bd_proc_sys_reset_1_0/sim/crc32_bd_proc_sys_reset_1_0.vhd" \
"c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_processing_system7_0_0/crc32_bd_processing_system7_0_0_sim_netlist.vhdl" \
"../../../bd/crc32_bd/ip/crc32_bd_bram_crc32_controller_0_0/sim/crc32_bd_bram_crc32_controller_0_0.vhd" \
"../../../bd/crc32_bd/ip/crc32_bd_system_ila_0_0/bd_0/ip/ip_0/sim/bd_ad37_ila_lib_0.vhd" \
"../../../bd/crc32_bd/ip/crc32_bd_system_ila_0_0/bd_0/sim/bd_ad37.vhd" \
"../../../bd/crc32_bd/ip/crc32_bd_system_ila_0_0/sim/crc32_bd_system_ila_0_0.vhd" \
"../../../bd/crc32_bd/sim/crc32_bd.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

