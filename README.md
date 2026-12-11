# Phenix Kernel Hi6250 — Linux 6.1 LTS experiment

Experimental downstream port of Linux 6.1 LTS to the Huawei Hi6250 / Kirin 659 platform.

This repository is intentionally separate from the stable 4.9 tree:

- stable 4.9: `FanshuoY/android_kernel_huawei_hi6250`
- this repo: 6.1 experiment only
- no DTBO / vendor_boot work in the first stage
- build output includes `Image.gz`, `.config`, `System.map`, and kernel-partition `.img` files

## Device baseline

Collected from the connected device over ADB:

| Item | Value |
|---|---|
| Board | `hi6250` / Kirin 659 |
| Product SKU | `FIG-AL10` |
| Android | 13 (GSI, Pixel 5 fingerprint) |
| Current kernel | `4.9.337-Phenix` |
| Panel | `TM_OTM1911A 5P65 VIDEO TFT 1080 x 2160` |
| Touch | FocalTech (`focal`) |
| WiFi | `hi1102` |
| Charger | `hi6522` |
| Audio codec | `hi6555` |
| Kernel partition | 24 MiB (`mmcblk0p31`) |
| DTS partition | 28 MiB (`mmcblk0p35`) |
| DTO partition | 4 MiB (`mmcblk0p36`) |

The device boots with the old 4.9 DTB from the `dts` partition; the first 6.1 build will use that DTB unchanged.

## Baseline

- Kernel: ACK `android14-6.1-lts`
- Pinned commit: `0c5c6d4624c87190f33e691a3b52c05b611c0a54`
- Current config strategy: `gki_defconfig` + `configs/hi6250.fragment`
- Toolchain: AOSP Clang/LLVM from Ubuntu, `LLVM=1`

## Build

GitHub Actions builds on every push to `main` and on manual dispatch. The workflow fetches the pinned ACK tree, applies the config fragment, and uploads `Image.gz`.

## Status

- [x] Device baseline captured
- [x] New public repository created
- [x] 6.1 `Image.gz` builds (run 48742570092, 2026-12-11)
- [ ] 6.1 boots to console (packaged to kernel partition; PL011 `ttyAMA0` + earlycon)
- [ ] Android init
- [ ] display / touch
- [ ] WiFi / modem / audio
- [ ] SukiSU

No claim of bootability yet. A successful compile is not a successful boot.

## Rules

- Never flash `boot`; use `fastboot flash kernel`.
- Do not use `dd` for the kernel.
- Keep the 4.9 tree untouched and available for rollback.
- Do not commit build outputs or downloaded ACK source.
