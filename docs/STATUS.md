# Status

## 2026-12-11

### Device

- `ro.board.platform=hi6250`
- `ro.boot.product.hardware.sku=FIG-AL10`
- `uname -r=4.9.337-Phenix`
- Android 13 GSI (Pixel 5 fingerprint)
- `console=ttyS0` is present in the stock cmdline
- kernel partition 24 MiB
- DTS/DTO are separate partitions; first stage does not touch them

### Repository

- New public experiment repo: `FanshuoY/Phenix_Kernel_Hi6250_6.1`
- ACK 6.1 pinned at `0c5c6d4624c87190f33e691a3b52c05b611c0a54`
- First build workflow added; build result not yet confirmed.

### Next

1. Confirm the 6.1 `Image.gz` builds.
2. Add a minimal Hi6250 DTS or reuse the stock DTB.
3. Package a `kernel` image and test console boot.
4. Only after console works, start Android init and display/touch.
