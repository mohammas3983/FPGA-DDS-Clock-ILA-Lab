//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
//Date        : Sat Oct 10 14:54:19 2026
//Host        : OBSIDIAN running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=1,da_ps7_cnt=1,synth_mode=Global}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_in1_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_IN1_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_IN1_0, CLK_DOMAIN design_1_clk_in1_0, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input clk_in1_0;

  wire Net;
  wire clk_in1_0_1;
  wire clk_wiz_0_locked;
  (* CONN_BUS_INFO = "dds_compiler_0_M_AXIS_DATA xilinx.com:interface:axis:1.0 None TDATA" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire [31:0]dds_compiler_0_M_AXIS_DATA_TDATA;
  (* CONN_BUS_INFO = "dds_compiler_0_M_AXIS_DATA xilinx.com:interface:axis:1.0 None TVALID" *) (* DEBUG = "true" *) (* MARK_DEBUG *) wire dds_compiler_0_M_AXIS_DATA_TVALID;

  assign clk_in1_0_1 = clk_in1_0;
  design_1_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(clk_in1_0_1),
        .clk_out1(Net),
        .locked(clk_wiz_0_locked));
  design_1_dds_compiler_0_0 dds_compiler_0
       (.aclk(Net),
        .aresetn(clk_wiz_0_locked),
        .m_axis_data_tdata(dds_compiler_0_M_AXIS_DATA_TDATA),
        .m_axis_data_tready(1'b1),
        .m_axis_data_tvalid(dds_compiler_0_M_AXIS_DATA_TVALID));
  design_1_system_ila_0_0 system_ila_0
       (.SLOT_0_AXIS_tdata(dds_compiler_0_M_AXIS_DATA_TDATA),
        .SLOT_0_AXIS_tlast(1'b0),
        .SLOT_0_AXIS_tready(1'b1),
        .SLOT_0_AXIS_tvalid(dds_compiler_0_M_AXIS_DATA_TVALID),
        .clk(Net),
        .resetn(clk_wiz_0_locked));
endmodule
