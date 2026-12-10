// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 10 14:19:56 2026
// Host        : LAPTOP-A1OPUR72 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_bram_crc32_controller_0_0/crc32_bd_bram_crc32_controller_0_0_sim_netlist.v
// Design      : crc32_bd_bram_crc32_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "crc32_bd_bram_crc32_controller_0_0,bram_crc32_controller,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "bram_crc32_controller,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module crc32_bd_bram_crc32_controller_0_0
   (clk,
    rst,
    bram_en,
    bram_addr,
    bram_dout,
    crc_clear,
    crc_data_in,
    crc_data_valid,
    crc_ready,
    crc_in,
    crc_out,
    done,
    cycle_cnt);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  output bram_en;
  output [15:0]bram_addr;
  input [7:0]bram_dout;
  output crc_clear;
  output [7:0]crc_data_in;
  output crc_data_valid;
  input crc_ready;
  input [31:0]crc_in;
  output [31:0]crc_out;
  output done;
  output [31:0]cycle_cnt;

  wire [15:0]bram_addr;
  wire [7:0]bram_dout;
  wire bram_en;
  wire clk;
  wire crc_clear;
  wire crc_data_valid;
  wire [31:0]crc_in;
  wire crc_ready;
  wire [31:0]cycle_cnt;
  wire done;
  wire rst;

  assign crc_data_in[7:0] = bram_dout;
  assign crc_out[31:0] = crc_in;
  crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller U0
       (.bram_addr(bram_addr),
        .bram_en(bram_en),
        .clk(clk),
        .crc_clear(crc_clear),
        .crc_data_valid(crc_data_valid),
        .crc_ready(crc_ready),
        .cycle_cnt(cycle_cnt),
        .done(done),
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "bram_crc32_controller" *) 
module crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller
   (bram_addr,
    crc_clear,
    crc_data_valid,
    cycle_cnt,
    bram_en,
    done,
    rst,
    clk,
    crc_ready);
  output [15:0]bram_addr;
  output crc_clear;
  output crc_data_valid;
  output [31:0]cycle_cnt;
  output bram_en;
  output done;
  input rst;
  input clk;
  input crc_ready;

  wire \FSM_onehot_state[4]_i_1_n_0 ;
  wire \FSM_onehot_state[5]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire \FSM_onehot_state_reg_n_0_[3] ;
  wire \FSM_onehot_state_reg_n_0_[4] ;
  wire \FSM_onehot_state_reg_n_0_[5] ;
  wire addr_cnt;
  wire \addr_cnt[0]_i_1_n_0 ;
  wire \addr_cnt[10]_i_1_n_0 ;
  wire \addr_cnt[11]_i_1_n_0 ;
  wire \addr_cnt[12]_i_1_n_0 ;
  wire \addr_cnt[13]_i_1_n_0 ;
  wire \addr_cnt[14]_i_1_n_0 ;
  wire \addr_cnt[15]_i_2_n_0 ;
  wire \addr_cnt[15]_i_3_n_0 ;
  wire \addr_cnt[15]_i_4_n_0 ;
  wire \addr_cnt[15]_i_5_n_0 ;
  wire \addr_cnt[15]_i_6_n_0 ;
  wire \addr_cnt[1]_i_1_n_0 ;
  wire \addr_cnt[2]_i_1_n_0 ;
  wire \addr_cnt[3]_i_1_n_0 ;
  wire \addr_cnt[4]_i_1_n_0 ;
  wire \addr_cnt[5]_i_1_n_0 ;
  wire \addr_cnt[6]_i_1_n_0 ;
  wire \addr_cnt[7]_i_1_n_0 ;
  wire \addr_cnt[8]_i_1_n_0 ;
  wire \addr_cnt[9]_i_1_n_0 ;
  wire [15:0]bram_addr;
  wire bram_en;
  wire bram_en_i_1_n_0;
  wire clk;
  wire crc_clear;
  wire crc_clear_reg;
  wire crc_data_valid;
  wire crc_ready;
  wire crc_valid_reg;
  wire \cyc_reg[0]_i_1_n_0 ;
  wire \cyc_reg_reg[12]_i_1_n_0 ;
  wire \cyc_reg_reg[12]_i_1_n_1 ;
  wire \cyc_reg_reg[12]_i_1_n_2 ;
  wire \cyc_reg_reg[12]_i_1_n_3 ;
  wire \cyc_reg_reg[16]_i_1_n_0 ;
  wire \cyc_reg_reg[16]_i_1_n_1 ;
  wire \cyc_reg_reg[16]_i_1_n_2 ;
  wire \cyc_reg_reg[16]_i_1_n_3 ;
  wire \cyc_reg_reg[20]_i_1_n_0 ;
  wire \cyc_reg_reg[20]_i_1_n_1 ;
  wire \cyc_reg_reg[20]_i_1_n_2 ;
  wire \cyc_reg_reg[20]_i_1_n_3 ;
  wire \cyc_reg_reg[24]_i_1_n_0 ;
  wire \cyc_reg_reg[24]_i_1_n_1 ;
  wire \cyc_reg_reg[24]_i_1_n_2 ;
  wire \cyc_reg_reg[24]_i_1_n_3 ;
  wire \cyc_reg_reg[28]_i_1_n_0 ;
  wire \cyc_reg_reg[28]_i_1_n_1 ;
  wire \cyc_reg_reg[28]_i_1_n_2 ;
  wire \cyc_reg_reg[28]_i_1_n_3 ;
  wire \cyc_reg_reg[31]_i_2_n_2 ;
  wire \cyc_reg_reg[31]_i_2_n_3 ;
  wire \cyc_reg_reg[4]_i_1_n_0 ;
  wire \cyc_reg_reg[4]_i_1_n_1 ;
  wire \cyc_reg_reg[4]_i_1_n_2 ;
  wire \cyc_reg_reg[4]_i_1_n_3 ;
  wire \cyc_reg_reg[8]_i_1_n_0 ;
  wire \cyc_reg_reg[8]_i_1_n_1 ;
  wire \cyc_reg_reg[8]_i_1_n_2 ;
  wire \cyc_reg_reg[8]_i_1_n_3 ;
  wire [31:0]cycle_cnt;
  wire done;
  wire done_i_1_n_0;
  wire [15:1]in5;
  wire measuring_i_1_n_0;
  wire measuring_reg_n_0;
  wire [31:31]p_0_in;
  wire [31:1]plusOp;
  wire plusOp_carry__0_n_0;
  wire plusOp_carry__0_n_1;
  wire plusOp_carry__0_n_2;
  wire plusOp_carry__0_n_3;
  wire plusOp_carry__1_n_0;
  wire plusOp_carry__1_n_1;
  wire plusOp_carry__1_n_2;
  wire plusOp_carry__1_n_3;
  wire plusOp_carry__2_n_2;
  wire plusOp_carry__2_n_3;
  wire plusOp_carry_n_0;
  wire plusOp_carry_n_1;
  wire plusOp_carry_n_2;
  wire plusOp_carry_n_3;
  wire rst;
  wire [3:2]\NLW_cyc_reg_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_cyc_reg_reg[31]_i_2_O_UNCONNECTED ;
  wire [3:2]NLW_plusOp_carry__2_CO_UNCONNECTED;
  wire [3:3]NLW_plusOp_carry__2_O_UNCONNECTED;

  LUT5 #(
    .INIT(32'h00000002)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(\addr_cnt[15]_i_6_n_0 ),
        .I2(\addr_cnt[15]_i_5_n_0 ),
        .I3(\addr_cnt[15]_i_4_n_0 ),
        .I4(\addr_cnt[15]_i_3_n_0 ),
        .O(\FSM_onehot_state[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEAA)) 
    \FSM_onehot_state[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(\FSM_onehot_state_reg_n_0_[4] ),
        .I3(crc_ready),
        .I4(crc_clear_reg),
        .I5(\FSM_onehot_state_reg_n_0_[3] ),
        .O(\FSM_onehot_state[5]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_state[5]_i_1_n_0 ),
        .D(1'b0),
        .Q(crc_clear_reg),
        .S(rst));
  (* FSM_ENCODED_STATES = "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_state[5]_i_1_n_0 ),
        .D(addr_cnt),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_state[5]_i_1_n_0 ),
        .D(\FSM_onehot_state_reg_n_0_[1] ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_state[5]_i_1_n_0 ),
        .D(\FSM_onehot_state_reg_n_0_[2] ),
        .Q(\FSM_onehot_state_reg_n_0_[3] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(clk),
        .CE(\FSM_onehot_state[5]_i_1_n_0 ),
        .D(\FSM_onehot_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(rst));
  (* FSM_ENCODED_STATES = "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(clk),
        .CE(\FSM_onehot_state[5]_i_1_n_0 ),
        .D(\FSM_onehot_state_reg_n_0_[4] ),
        .Q(\FSM_onehot_state_reg_n_0_[5] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \addr_cnt[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(bram_addr[0]),
        .O(\addr_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[10]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[10]),
        .O(\addr_cnt[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[11]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[11]),
        .O(\addr_cnt[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[12]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[12]),
        .O(\addr_cnt[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[13]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[13]),
        .O(\addr_cnt[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[14]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[14]),
        .O(\addr_cnt[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAAAAAA8)) 
    \addr_cnt[15]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(\addr_cnt[15]_i_3_n_0 ),
        .I2(\addr_cnt[15]_i_4_n_0 ),
        .I3(\addr_cnt[15]_i_5_n_0 ),
        .I4(\addr_cnt[15]_i_6_n_0 ),
        .I5(crc_clear_reg),
        .O(addr_cnt));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[15]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[15]),
        .O(\addr_cnt[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFF7)) 
    \addr_cnt[15]_i_3 
       (.I0(bram_addr[5]),
        .I1(bram_addr[4]),
        .I2(bram_addr[7]),
        .I3(bram_addr[6]),
        .O(\addr_cnt[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFF7F)) 
    \addr_cnt[15]_i_4 
       (.I0(bram_addr[1]),
        .I1(bram_addr[0]),
        .I2(bram_addr[2]),
        .I3(bram_addr[3]),
        .O(\addr_cnt[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hEFFF)) 
    \addr_cnt[15]_i_5 
       (.I0(bram_addr[13]),
        .I1(bram_addr[12]),
        .I2(bram_addr[15]),
        .I3(bram_addr[14]),
        .O(\addr_cnt[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \addr_cnt[15]_i_6 
       (.I0(bram_addr[9]),
        .I1(bram_addr[8]),
        .I2(bram_addr[11]),
        .I3(bram_addr[10]),
        .O(\addr_cnt[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[1]),
        .O(\addr_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[2]),
        .O(\addr_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[3]),
        .O(\addr_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[4]),
        .O(\addr_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[5]),
        .O(\addr_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[6]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[6]),
        .O(\addr_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[7]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[7]),
        .O(\addr_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[8]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[8]),
        .O(\addr_cnt[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \addr_cnt[9]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[3] ),
        .I1(in5[9]),
        .O(\addr_cnt[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[0] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[0]_i_1_n_0 ),
        .Q(bram_addr[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[10] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[10]_i_1_n_0 ),
        .Q(bram_addr[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[11] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[11]_i_1_n_0 ),
        .Q(bram_addr[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[12] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[12]_i_1_n_0 ),
        .Q(bram_addr[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[13] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[13]_i_1_n_0 ),
        .Q(bram_addr[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[14] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[14]_i_1_n_0 ),
        .Q(bram_addr[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[15] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[15]_i_2_n_0 ),
        .Q(bram_addr[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[1] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[1]_i_1_n_0 ),
        .Q(bram_addr[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[2] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[2]_i_1_n_0 ),
        .Q(bram_addr[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[3] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[3]_i_1_n_0 ),
        .Q(bram_addr[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[4] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[4]_i_1_n_0 ),
        .Q(bram_addr[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[5] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[5]_i_1_n_0 ),
        .Q(bram_addr[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[6] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[6]_i_1_n_0 ),
        .Q(bram_addr[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[7] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[7]_i_1_n_0 ),
        .Q(bram_addr[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[8] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[8]_i_1_n_0 ),
        .Q(bram_addr[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \addr_cnt_reg[9] 
       (.C(clk),
        .CE(addr_cnt),
        .D(\addr_cnt[9]_i_1_n_0 ),
        .Q(bram_addr[9]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hF7F0)) 
    bram_en_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[4] ),
        .I1(crc_ready),
        .I2(crc_clear_reg),
        .I3(bram_en),
        .O(bram_en_i_1_n_0));
  FDRE bram_en_reg
       (.C(clk),
        .CE(1'b1),
        .D(bram_en_i_1_n_0),
        .Q(bram_en),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    crc_clear_reg_reg
       (.C(clk),
        .CE(1'b1),
        .D(crc_clear_reg),
        .Q(crc_clear),
        .R(rst));
  LUT2 #(
    .INIT(4'h8)) 
    crc_valid_reg_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(crc_ready),
        .O(crc_valid_reg));
  FDRE #(
    .INIT(1'b0)) 
    crc_valid_reg_reg
       (.C(clk),
        .CE(1'b1),
        .D(crc_valid_reg),
        .Q(crc_data_valid),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hDE)) 
    \cyc_reg[0]_i_1 
       (.I0(measuring_reg_n_0),
        .I1(crc_clear_reg),
        .I2(cycle_cnt[0]),
        .O(\cyc_reg[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \cyc_reg[31]_i_1 
       (.I0(rst),
        .I1(crc_clear_reg),
        .O(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\cyc_reg[0]_i_1_n_0 ),
        .Q(cycle_cnt[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[10] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[10]),
        .Q(cycle_cnt[10]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[11] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[11]),
        .Q(cycle_cnt[11]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[12] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[12]),
        .Q(cycle_cnt[12]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[12]_i_1 
       (.CI(\cyc_reg_reg[8]_i_1_n_0 ),
        .CO({\cyc_reg_reg[12]_i_1_n_0 ,\cyc_reg_reg[12]_i_1_n_1 ,\cyc_reg_reg[12]_i_1_n_2 ,\cyc_reg_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[12:9]),
        .S(cycle_cnt[12:9]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[13] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[13]),
        .Q(cycle_cnt[13]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[14] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[14]),
        .Q(cycle_cnt[14]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[15] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[15]),
        .Q(cycle_cnt[15]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[16] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[16]),
        .Q(cycle_cnt[16]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[16]_i_1 
       (.CI(\cyc_reg_reg[12]_i_1_n_0 ),
        .CO({\cyc_reg_reg[16]_i_1_n_0 ,\cyc_reg_reg[16]_i_1_n_1 ,\cyc_reg_reg[16]_i_1_n_2 ,\cyc_reg_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[16:13]),
        .S(cycle_cnt[16:13]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[17] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[17]),
        .Q(cycle_cnt[17]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[18] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[18]),
        .Q(cycle_cnt[18]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[19] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[19]),
        .Q(cycle_cnt[19]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[1] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[1]),
        .Q(cycle_cnt[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[20] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[20]),
        .Q(cycle_cnt[20]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[20]_i_1 
       (.CI(\cyc_reg_reg[16]_i_1_n_0 ),
        .CO({\cyc_reg_reg[20]_i_1_n_0 ,\cyc_reg_reg[20]_i_1_n_1 ,\cyc_reg_reg[20]_i_1_n_2 ,\cyc_reg_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[20:17]),
        .S(cycle_cnt[20:17]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[21] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[21]),
        .Q(cycle_cnt[21]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[22] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[22]),
        .Q(cycle_cnt[22]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[23] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[23]),
        .Q(cycle_cnt[23]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[24] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[24]),
        .Q(cycle_cnt[24]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[24]_i_1 
       (.CI(\cyc_reg_reg[20]_i_1_n_0 ),
        .CO({\cyc_reg_reg[24]_i_1_n_0 ,\cyc_reg_reg[24]_i_1_n_1 ,\cyc_reg_reg[24]_i_1_n_2 ,\cyc_reg_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[24:21]),
        .S(cycle_cnt[24:21]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[25] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[25]),
        .Q(cycle_cnt[25]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[26] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[26]),
        .Q(cycle_cnt[26]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[27] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[27]),
        .Q(cycle_cnt[27]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[28] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[28]),
        .Q(cycle_cnt[28]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[28]_i_1 
       (.CI(\cyc_reg_reg[24]_i_1_n_0 ),
        .CO({\cyc_reg_reg[28]_i_1_n_0 ,\cyc_reg_reg[28]_i_1_n_1 ,\cyc_reg_reg[28]_i_1_n_2 ,\cyc_reg_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[28:25]),
        .S(cycle_cnt[28:25]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[29] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[29]),
        .Q(cycle_cnt[29]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[2] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[2]),
        .Q(cycle_cnt[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[30] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[30]),
        .Q(cycle_cnt[30]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[31] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[31]),
        .Q(cycle_cnt[31]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[31]_i_2 
       (.CI(\cyc_reg_reg[28]_i_1_n_0 ),
        .CO({\NLW_cyc_reg_reg[31]_i_2_CO_UNCONNECTED [3:2],\cyc_reg_reg[31]_i_2_n_2 ,\cyc_reg_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_cyc_reg_reg[31]_i_2_O_UNCONNECTED [3],plusOp[31:29]}),
        .S({1'b0,cycle_cnt[31:29]}));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[3] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[3]),
        .Q(cycle_cnt[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[4] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[4]),
        .Q(cycle_cnt[4]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[4]_i_1 
       (.CI(1'b0),
        .CO({\cyc_reg_reg[4]_i_1_n_0 ,\cyc_reg_reg[4]_i_1_n_1 ,\cyc_reg_reg[4]_i_1_n_2 ,\cyc_reg_reg[4]_i_1_n_3 }),
        .CYINIT(cycle_cnt[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[4:1]),
        .S(cycle_cnt[4:1]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[5] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[5]),
        .Q(cycle_cnt[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[6] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[6]),
        .Q(cycle_cnt[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[7] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[7]),
        .Q(cycle_cnt[7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[8] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[8]),
        .Q(cycle_cnt[8]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \cyc_reg_reg[8]_i_1 
       (.CI(\cyc_reg_reg[4]_i_1_n_0 ),
        .CO({\cyc_reg_reg[8]_i_1_n_0 ,\cyc_reg_reg[8]_i_1_n_1 ,\cyc_reg_reg[8]_i_1_n_2 ,\cyc_reg_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[8:5]),
        .S(cycle_cnt[8:5]));
  FDRE #(
    .INIT(1'b0)) 
    \cyc_reg_reg[9] 
       (.C(clk),
        .CE(measuring_reg_n_0),
        .D(plusOp[9]),
        .Q(cycle_cnt[9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hDC)) 
    done_i_1
       (.I0(crc_clear_reg),
        .I1(\FSM_onehot_state_reg_n_0_[5] ),
        .I2(done),
        .O(done_i_1_n_0));
  FDRE done_reg
       (.C(clk),
        .CE(1'b1),
        .D(done_i_1_n_0),
        .Q(done),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFF2A)) 
    measuring_i_1
       (.I0(measuring_reg_n_0),
        .I1(crc_ready),
        .I2(\FSM_onehot_state_reg_n_0_[4] ),
        .I3(crc_clear_reg),
        .O(measuring_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    measuring_reg
       (.C(clk),
        .CE(1'b1),
        .D(measuring_i_1_n_0),
        .Q(measuring_reg_n_0),
        .R(rst));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry
       (.CI(1'b0),
        .CO({plusOp_carry_n_0,plusOp_carry_n_1,plusOp_carry_n_2,plusOp_carry_n_3}),
        .CYINIT(bram_addr[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[4:1]),
        .S(bram_addr[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__0
       (.CI(plusOp_carry_n_0),
        .CO({plusOp_carry__0_n_0,plusOp_carry__0_n_1,plusOp_carry__0_n_2,plusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[8:5]),
        .S(bram_addr[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__1
       (.CI(plusOp_carry__0_n_0),
        .CO({plusOp_carry__1_n_0,plusOp_carry__1_n_1,plusOp_carry__1_n_2,plusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(in5[12:9]),
        .S(bram_addr[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__2
       (.CI(plusOp_carry__1_n_0),
        .CO({NLW_plusOp_carry__2_CO_UNCONNECTED[3:2],plusOp_carry__2_n_2,plusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_plusOp_carry__2_O_UNCONNECTED[3],in5[15:13]}),
        .S({1'b0,bram_addr[15:13]}));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
