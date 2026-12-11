# Status

## 2026-12-11

### 6.1 build

- Kernel: 6.1.156
- ACK baseline: `android14-6.1-lts`
- Pinned commit: `0c5c6d4624c87190f33e691a3b52c05b611c0a54`
- Workflow run: `48742570092` — success
- Artifact: `phenix-hi6250-6.1-image`, 12,269,632 bytes (zip)
- No device test yet. Compile success is not boot success.

### Device baseline

- `FIG-AL10` / `hi6250`
- Panel: `TM_OTM1911A 5P65 1080x2160`
- UART: PL011 `ttyAMA0` @ `0xfdf02000`
- Current 4.9 cmdline uses `console=ttyS0`; this does not register a serial console.

### Log channels

- `pstore`/`ramoops`: configured; `/sys/fs/pstore` empty; actual write not verified.
- `dfx`: bootloader + 4.9 kernel/init logs readable; 6.1 kernel segment requires the 4.9 `tlogger` driver.
- `bootfail_info`: 4.9 panic PC records readable; 6.1 requires bootfail/blackbox.
- `ttyAMA0`: PL011; next build uses `console=ttyAMA0,115200 earlycon=pl011,0xfdf02000 ignore_loglevel`.

### Next

1. Build with the corrected PL011 console.
2. Package a `kernel` image.
3. Flash only `kernel`; read `dfx`/`pstore` on failure.