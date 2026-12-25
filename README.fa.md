<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="DDS Compiler, Clocking Wizard & System ILA" width="100%" />
  <br/><br/>
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation</a></p>
</div>

---

## معماری سیستم

```mermaid
flowchart LR
    CLK["clk_wiz_0 (MMCM)"] --> DDS["DDS Compiler"]
    DDS --> ILA["System ILA"]
```

## فایل‌های کلیدی
- `design_1.bd` و `design_1_bd.tcl`: بلوک دیزاین و اسکریپت بازسازی خودکار
- `j2.xdc`: قیدهای سخت‌افزاری برد
- `design_1_wrapper.v`: رپر سطح بالای Verilog

## نحوه اجرا
در Vivado فایل `design_1_bd.tcl` را اجرا کرده، قید `j2.xdc` را اضافه کنید و پس از تولید Bitstream در **Hardware Manager** امواج DDS را روی ILA مشاهده کنید.


---

<div align="center">
  <strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>

</div>
