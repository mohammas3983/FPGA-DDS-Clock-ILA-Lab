<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="آزمایش DDS Compiler، Clocking Wizard و System ILA روی FPGA" width="100%" />
  <br/><br/>
  <a href="#فهرست-کامل-فایل‌ها"><img alt="Files" src="https://img.shields.io/badge/Files-16-34d399?style=for-the-badge" /></a>
  <a href="#مرجع-ماژول‌های-rtl"><img alt="HDL" src="https://img.shields.io/badge/HDL-3-a78bfa?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation (مستندات کامل)</a></p>

</div>

---

## معرفی جامع پروژه

آزمایش Vivado برای سنتز موج با DDS Compiler، تولید کلاک با MMCM و مشاهده بلادرنگ سیگنال‌ها روی System ILA.

تمام جداول ماژول‌ها، پورت‌ها، پارامترها، قیدهای `.xdc`، آمار فایل‌های `.coe/.mem` و هش‌های SHA-256 **مستقیماً از سورس واقعی داخل مخزن استخراج شده‌اند**.

---

## آمار و ساختار مخزن

| شاخص | مقدار |
| --- | :---: |
| **کل فایل‌های تمیز** | `16` |
| **فایل‌های Verilog / SystemVerilog** | `3` |
| **فایل‌های VHDL** | `0` |
| **فایل‌های قید XDC** | `5` |
| **فایل‌های حافظه/ضریب (`.coe/.mem`)** | `0` |
| **اسکریپت‌های Python / TCL / MATLAB** | `2` |
| **گزارش‌های PDF** | `0` |
| **مجموع خطوط کد (HDL + اسکریپت)** | `592` |
| **حجم کل مخزن** | `75.7 KB` |

---

## مرجع ماژول‌های RTL

### 1. ماژول `design_1_wrapper` — [`project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v) (`20` خط | SHA-256: `c08332b7`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk_in1_0` |

### 2. ماژول `design_1` — [`project_2.srcs/sources_1/bd/design_1/sim/design_1.v`](project_2.srcs/sources_1/bd/design_1/sim/design_1.v) (`41` خط | SHA-256: `f2e63e7a`)

### 3. ماژول `design_1` — [`project_2.srcs/sources_1/bd/design_1/synth/design_1.v`](project_2.srcs/sources_1/bd/design_1/synth/design_1.v) (`41` خط | SHA-256: `f2e63e7a`)

---

## فهرست کامل فایل‌ها

| # | مسیر فایل | نوع | حجم | SHA-256 |
| :---: | --- | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | `0.5 KB` | `bad346e4` |
| 2 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | `2.4 KB` | `28f2fb03` |
| 3 | [`LICENSE`](LICENSE) | `—` | `1.1 KB` | `866df8cf` |
| 4 | [`project_2.srcs/constrs_1/new/j2.xdc`](project_2.srcs/constrs_1/new/j2.xdc) | `.xdc` | `0.1 KB` | `2afd33cd` |
| 5 | [`project_2.srcs/sources_1/bd/design_1/design_1.bd`](project_2.srcs/sources_1/bd/design_1/design_1.bd) | `.bd` | `6.0 KB` | `48c400a5` |
| 6 | [`project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v`](project_2.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v) | `.v` | `0.7 KB` | `c08332b7` |
| 7 | [`project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl`](project_2.srcs/sources_1/bd/design_1/hw_handoff/design_1_bd.tcl) | `.tcl` | `9.0 KB` | `4107cb66` |
| 8 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0.xdc) | `.xdc` | `2.7 KB` | `35cebc04` |
| 9 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_board.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_board.xdc) | `.xdc` | `0.1 KB` | `7ad209b6` |
| 10 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/bd_f60c.bd`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/bd_f60c.bd) | `.bd` | `10.9 KB` | `1b5d022a` |
| 11 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/hw_handoff/design_1_system_ila_0_0_bd.tcl`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/hw_handoff/design_1_system_ila_0_0_bd.tcl) | `.tcl` | `8.6 KB` | `58fdefba` |
| 12 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila.xdc) | `.xdc` | `21.8 KB` | `9444516b` |
| 13 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila_impl.xdc`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_0/ila_v6_2/constraints/ila_impl.xdc) | `.xdc` | `7.4 KB` | `2fb4f5ac` |
| 14 | [`project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_1/mux_core.txt`](project_2.srcs/sources_1/bd/design_1/ip/design_1_system_ila_0_0/bd_0/ip/ip_1/mux_core.txt) | `.txt` | `0.0 KB` | `0c2e14a5` |
| 15 | [`project_2.srcs/sources_1/bd/design_1/sim/design_1.v`](project_2.srcs/sources_1/bd/design_1/sim/design_1.v) | `.v` | `2.3 KB` | `f2e63e7a` |
| 16 | [`project_2.srcs/sources_1/bd/design_1/synth/design_1.v`](project_2.srcs/sources_1/bd/design_1/synth/design_1.v) | `.v` | `2.3 KB` | `f2e63e7a` |

---

## راهنمای اجرا و عیب‌یابی

- فایل‌های RTL و تست‌بنچ‌ها را در یک پروژه Vivado هدف قرار داده و `Behavioral Simulation` یا `Synthesis → Implementation → Bitstream` را اجرا کنید.
- هشدار `ZPS7-1` در طراحی‌های تمام-PL روی Zynq-7000 طبیعی است و مانع پروگرم کردن از طریق JTAG نیست.
- تمام پوشه‌های بیلد سنگین Vivado و `ipshared/` توسط `.gitignore` حذف شده‌اند.

---

<div align="center"><strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a> | لایسنس MIT</div>
</div>