# Log channels

The device has four useful channels during 6.1 bring-up:

1. **pstore / ramoops** — generic, in reserved DRAM at `0x34800000`, 1 MiB; console 512 KiB, pmsg 128 KiB, record 128 KiB. Read `/sys/fs/pstore` after a panic or warm reset.
2. **dfx** — 16 MiB raw partition. Bootloader segment is written by the bootloader; kernel/init segment in 4.9 comes from `tlogger`. 6.1 does not have `tlogger` yet.
3. **bootfail_info** — 2 MiB raw partition with 4 KiB records. Existing records are from 4.9 bootfail/blackbox; 6.1 does not have that driver yet.
4. **ttyAMA0** — PL011 at `0xfdf02000`, IRQ 50, 19.2 MHz. The current `console=ttyS0` is wrong.

Recommended 6.1 cmdline:

```text
console=ttyAMA0,115200 earlycon=pl011,0xfdf02000 ignore_loglevel
```

`kerneldump` is disabled in the stock DTB; `/proc/last_kmsg` is absent; `mntndump` is not a kernel log channel.