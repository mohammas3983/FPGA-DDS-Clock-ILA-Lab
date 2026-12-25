<div align="center">
  <img src="docs/banner.svg" alt="DDS Compiler, Clocking Wizard & System ILA" width="100%" />
  <br/><br/>
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)
  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی</a></p>
</div>

---

## Architecture Overview

```mermaid
flowchart LR
    CLK["clk_wiz_0<br/>(MMCM Clocking)"] --> DDS["DDS Waveform Generator"]
    DDS --> ILA["System ILA<br/>(Real-Time Capture)"]
```

## Key Files

| File | Description |
| --- | --- |
| `project_2.srcs/sources_1/bd/design_1/design_1.bd` | Vivado Block Design uniting Clocking Wizard, DDS, and System ILA |
| `project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl` | TCL script for recreating the design cleanly |
| `project_2.srcs/constrs_1/new/j2.xdc` | Board clock and I/O constraints |
| `project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v` | Top-level Verilog HDL wrapper |

## Getting Started

1. Source `design_1_bd.tcl` inside a Vivado RTL project.
2. Add `j2.xdc` to Constraints and generate the bitstream.
3. Open **Hardware Manager** to capture and inspect synthesized DDS waveforms on the System ILA dashboard.


---

<div align="center">
  <strong>MohammadSadegh Ghasemi</strong> — Isfahan University of Technology (IUT)<br/>
  GitHub: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>
