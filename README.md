<div align="center">
  <img src="docs/banner.svg" alt="FPGA DDS Compiler, Clocking Wizard & System ILA Lab" width="100%" />

  <br/><br/>

  <a href="https://github.com/mohammas3983/FPGA-DDS-Clock-ILA-Lab"><img alt="Repo" src="https://img.shields.io/badge/Repository-FPGA--DDS--Clock--ILA--Lab-0ea5e9?style=for-the-badge" /></a>
  <a href="#complete-file-by-file-inventory"><img alt="Files" src="https://img.shields.io/badge/Tracked%20Files-16-34d399?style=for-the-badge" /></a>
  <a href="#exhaustive-module--interface-reference"><img alt="HDL" src="https://img.shields.io/badge/HDL%20Sources-3-a78bfa?style=for-the-badge" /></a>
  <a href="#constraints--xdc-reference"><img alt="Constraints" src="https://img.shields.io/badge/XDC%20Files-5-f59e0b?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>

  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی (مستندات کامل)</a></p>
  
</div>

---

## Table of Contents

1. [Executive Engineering Summary](#executive-engineering-summary)
2. [Visual Gallery & Architecture Diagrams](#visual-gallery--architecture-diagrams)
3. [Repository Metrics & Composition](#repository-metrics--composition)
4. [Exhaustive Module & Interface Reference](#exhaustive-module--interface-reference)
5. [Constraints & XDC Reference](#constraints--xdc-reference)
6. [Memory / Filter Coefficient Analysis (`.coe` / `.mem`)](#memory--filter-coefficient-analysis-coe--mem)
7. [Scripts, Automation & Reports](#scripts-automation--reports)
8. [Complete File-by-File Inventory (with SHA-256)](#complete-file-by-file-inventory-with-sha-256)
9. [Simulation, Synthesis & Hardware Bring-Up Playbook](#simulation-synthesis--hardware-bring-up-playbook)
10. [Engineering Best Practices & Verification Checklist](#engineering-best-practices--verification-checklist)
11. [Troubleshooting Guide](#troubleshooting-guide)
12. [Author & License](#author--license)

---

## Executive Engineering Summary

Vivado Block Design laboratory uniting Xilinx `clk_wiz_0` MMCM clocking, DDS waveform generation, and `System ILA` integrated logic analysis for real-time on-chip verification.

Every module table, port width, constraint line, memory statistic, and SHA-256 digest in this README was **automatically extracted directly from the checked-in source files** so that documentation always matches the actual hardware implementation 1:1.

---

## Visual Gallery & Architecture Diagrams

---

## Repository Metrics & Composition

| Category | Count | Notes |
| --- | :---: | --- |
| **Total Tracked Source/Doc Files** | `16` | Excludes `.git/`, `.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/` |
| **Verilog / SystemVerilog Files** | `3` | `.v` / `.sv` RTL & testbench sources |
| **VHDL Files** | `0` | `.vhd` / `.vhdl` reference/IP sources |
| **XDC Constraint Files** | `5` | Clock, pinout, and I/O standard rules |
| **Memory / Coefficient Files** | `0` | `.coe` / `.mem` initialization vectors |
| **Python / TCL / MATLAB Scripts** | `2` | Asset builders, Vivado automation & prototypes |
| **PDF Reports** | `0` | Official lab & project documentation |
| **Total Code Lines (HDL + Scripts)** | `592` | Non-binary text lines |
| **Total Clean Repository Size** | `75.7 KB` | Fast clone & GitHub browsing |

---

## Exhaustive Module & Interface Reference

### 1. Module `design_1_wrapper` — [`project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v)
- **Source Lines:** `20` | **SHA-256:** `c08332b7`

| Direction | Type | Width | Signal(s) |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_in1_0` |

<details><summary>View Source Header Excerpt</summary>

```verilog
module design_1_wrapper
   (clk_in1_0);
  input clk_in1_0;

  wire clk_in1_0;

  design_1 design_1_i
       (.clk_in1_0(clk_in1_0));
endmodule
```

</details>

### 2. Module `design_1` — [`project_2.srcs/sources_1/bd/design_1/sim/design_1.v`](project_2.srcs/sources_1/bd/design_1/sim/design_1.v)
- **Source Lines:** `41` | **SHA-256:** `f2e63e7a`

<details><summary>View Source Header Excerpt</summary>

```verilog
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
```

</details>

### 3. Module `design_1` — [`project_2.srcs/sources_1/bd/design_1/synth/design_1.v`](project_2.srcs/sources_1/bd/design_1/synth/design_1.v)
- **Source Lines:** `41` | **SHA-256:** `f2e63e7a`

<details><summary>View Source Header Excerpt</summary>

```verilog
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
```

</details>

---

## Constraints & XDC Reference

### [`project_2.srcs/constrs_1/new/j2.xdc`](project_2.srcs/constrs_1/new/j2.xdc) (2 active directives)
```tcl
set_property PACKAGE_PIN U18 [get_ports clk_in1_0]
set_property IOSTANDARD LVCMOS33 [get_ports clk_in1_0]
```

### [`project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.xdc) (3 active directives)
```tcl
create_clock -period 20.000 [get_ports clk_in1]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.2
set_property PHASESHIFT_MODE WAVEFORM [get_cells -hierarchical *adv*]
```

### [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila.xdc) (35 active directives)
```tcl
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer*/din_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer*/dout_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_in_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_in_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_in_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_in_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_out_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.halt_out_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_out_transfer_inst/dout_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_reset_ctrl/asyncrounous_transfer.arm_out_transfer_inst/temp_reg0_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/iscnt_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/iwcnt_reg*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_7/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_CDONE/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_NS0/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/U_NS1/I_YESLUT6.I_YES_OREG.O_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/icap_wr_en_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/itrigger_out_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_15/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/use_probe_debug_circuit_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_15/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/en_adv_trigger_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/en_adv_trigger_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_1a/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/capture_qual_ctrl_2_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/reg_stream_ffd/I_EN_CTL_EQ1.U_CTL/xsdb_reg_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/debug_data_in_sync1_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/*.cfg_data_vec_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/cfg_data_vec_sync1_reg*" && IS_SEQUENTIAL} ]
set_false_path -from [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_regs/s_dclk_flag_reg*" && IS_SEQUENTIAL } ] -to [get_cells -hierarchical -filter { NAME =~ "*ila_core_inst/u_ila_regs/s_dclk_flag_sync1_reg*" && IS_SEQUENTIAL} ]
```

### [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila_impl.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila_impl.xdc) (14 active directives)
```tcl
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_pins -filter {REF_PIN_NAME=~D*} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/I_IS_TERMINATION_SLICE_W_OUTPUT_REG.DOUT_O_reg*"}]]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*" && IS_SEQUENTIAL } ]
set_false_path -from [get_pins -filter {REF_PIN_NAME=~CLK*} -of_objects [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp/allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]] -to [get_cells -hierarchical -filter { NAME =~  "*ila_core_inst/u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*" && IS_SEQUENTIAL } ]
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_CDONE/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_CDONE/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS1/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS1/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS0/I_YESLUT6.U_SRL32_*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/U_NS0/I_YESLUT6.I_YES_OREG.O_reg_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/iwcnt_reg[*]*"}]] -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/iscnt_reg[*]*"}]] -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/u_scnt_cmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WHCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_hcmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-1 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/U_WLCMPCE/I_YESLUT6.U_SRL32*"}]]  -to [get_pins -filter {REF_PIN_NAME=~CE} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_window_counter/u_wcnt_lcmp_q*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-10 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/u_srl*/S*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*allx_typeA_match_detection.ltlib_v1_0_0_allx_typeA_inst/DUT/I_WHOLE_SLICE.G_SLICE_IDX[*].U_ALL_SRL_SLICE/I_IS_TERMINATION_SLICE_W_OUTPUT_REG.DOUT_O_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
create_waiver -internal -scope -type CDC -id CDC-10 -from [get_pins -filter {REF_PIN_NAME=~CLK} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/u_cap_sample_counter/U_SCE/I_YESLUT6.U_SRLC16E*"}]]  -to [get_pins -filter {REF_PIN_NAME=~D} -of_objects [get_cells -hierarchical -filter {NAME =~ "*u_ila_cap_ctrl/u_cap_addrgen/icap_wr_en_reg*"}]]  -tags "1037291" -user "xsdbm" -description {CDC is handled through handshake process}
```

---

## Memory / Filter Coefficient Analysis (`.coe` / `.mem`)

*No `.coe` or `.mem` initialization files in this repository.*

---

## Scripts, Automation & Reports

| Artifact | Type | Lines / Size | Link |
| --- | :---: | :---: | :---: |
| `design_1_bd.tcl` | `.tcl` | `248` lines | [`project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) |
| `design_1_system_ila_0_0_bd.tcl` | `.tcl` | `242` lines | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/hw_handoff/design_1_system_ila_0_0_bd.tcl`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/hw_handoff/design_1_system_ila_0_0_bd.tcl) |

---

## Complete File-by-File Inventory (with SHA-256)

| # | Relative Path | Type | Size | Lines | SHA-256 (8) |
| :---: | --- | :---: | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | 0.5 KB | bin | `bad346e4` |
| 2 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | 2.4 KB | 22 | `28f2fb03` |
| 3 | [`LICENSE`](LICENSE) | `—` | 1.1 KB | bin | `866df8cf` |
| 4 | [`project_2.srcs/constrs_1/new/j2.xdc`](project_2.srcs/constrs_1/new/j2.xdc) | `.xdc` | 0.1 KB | 2 | `2afd33cd` |
| 5 | [`project_2.srcs/sources_1/bd/design_1/design_1.bd`](project_2.srcs/sources_1/bd/design_1/design_1.bd) | `.bd` | 6.0 KB | bin | `48c400a5` |
| 6 | [`project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v) | `.v` | 0.7 KB | 20 | `c08332b7` |
| 7 | [`project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) | `.tcl` | 9.0 KB | 248 | `4107cb66` |
| 8 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.xdc) | `.xdc` | 2.7 KB | 60 | `35cebc04` |
| 9 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_board.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_board.xdc) | `.xdc` | 0.1 KB | 2 | `7ad209b6` |
| 10 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/bd_f60c.bd`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/bd_f60c.bd) | `.bd` | 10.9 KB | bin | `1b5d022a` |
| 11 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/hw_handoff/design_1_system_ila_0_0_bd.tcl`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/hw_handoff/design_1_system_ila_0_0_bd.tcl) | `.tcl` | 8.6 KB | 242 | `58fdefba` |
| 12 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila.xdc) | `.xdc` | 21.8 KB | 103 | `9444516b` |
| 13 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila_impl.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila_impl.xdc) | `.xdc` | 7.4 KB | 30 | `2fb4f5ac` |
| 14 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_1/mux_core.txt`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_1/mux_core.txt) | `.txt` | 0.0 KB | 1 | `0c2e14a5` |
| 15 | [`project_2.srcs/sources_1/bd/design_1/sim/design_1.v`](project_2.srcs/sources_1/bd/design_1/sim/design_1.v) | `.v` | 2.3 KB | 41 | `f2e63e7a` |
| 16 | [`project_2.srcs/sources_1/bd/design_1/synth/design_1.v`](project_2.srcs/sources_1/bd/design_1/synth/design_1.v) | `.v` | 2.3 KB | 41 | `f2e63e7a` |

---

## Simulation, Synthesis & Hardware Bring-Up Playbook

### Behavioral Simulation (Vivado `xsim`)
```tcl
# 1. Create project targeting your Xilinx device (e.g., xc7z020clg400-2)
create_project sim_work ./sim_work -part xc7z020clg400-2 -force

# 2. Add design sources, testbenches, and constraints from this repository
# 3. Set the desired testbench module as top in sim_1
update_compile_order -fileset sim_1

# 4. Launch behavioral simulation and run to completion
launch_simulation
run all
```

### Synthesis, Implementation & Bitstream Flow
```tcl
launch_runs synth_1 -jobs 4
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
open_run impl_1
report_timing_summary -file timing_summary.rpt
report_drc -file drc_report.rpt
report_utilization -file utilization.rpt
```

### Engineering Best Practices & Verification Checklist
- [x] Auto-generated Vivado build folders (`.runs/`, `.cache/`, `.sim/`, `.Xil/`, `ipshared/`) excluded via `.gitignore`.
- [x] Clock constraints (`create_clock`) and I/O standards (`LVCMOS33` / `TMDS_33`) separated cleanly in `.xdc` files.
- [x] Testbenches kept alongside RTL designs for repeatable behavioral verification.
- [x] SHA-256 digests recorded for every tracked artifact for reproducibility and integrity audits.

### Troubleshooting Guide
| Symptom | Likely Root Cause | Resolution |
| --- | --- | --- |
| `ZPS7-1` DRC warning | Pure-PL Zynq-7000 design without ARM PS7 block | Safe to ignore for JTAG-only PL programming; instantiate PS7 if booting from SD/QSPI. |
| Missing IP core warning | Third-party IP (e.g., Digilent `rgb2dvi`) not bundled | Add the licensed IP repository path in **Project Settings → IP → Repository**. |
| Simulation timeout / flat output | `LOCKED` or active-low reset not released | Verify reset polarity and PLL lock wait window in the testbench. |
| Timing slack negative | High fanout or unpipelined combinational path | Inspect failing paths with `report_timing -npaths 10` and add pipeline registers. |

---

## Author & License

**MohammadSadegh Ghasemi** — Isfahan University of Technology (IUT)  
GitHub: [`@mohammas3983`](https://github.com/mohammas3983) • Licensed under the [MIT License](LICENSE).
