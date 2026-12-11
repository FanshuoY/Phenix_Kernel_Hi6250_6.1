# Flashing

This device has **no `boot` partition**. The boot image is written to `kernel`.

- target: `fastboot flash kernel <image>.img`
- never use `fastboot flash boot`
- never write the kernel with `dd`
- keep a working 4.9 image for rollback
- `kernel` partition is 24 MiB; the packaged image must stay below that

The image layout matches the stock 4.9 Kirin 659 image:

- Android boot image header v0
- page size 2048
- kernel address `0x00480000`
- ramdisk address `0x10400000`
- second address `0x01300000`
- tags address `0x07e00000`
- `Image.gz` starts at offset `0x800`
- no ramdisk and no second stage in the image

Check the header after packaging:

```bash
od -An -tx1 -N 64 Phenix_6.1_enforcing.img
# first 8 bytes must be: 41 4e 44 52 4f 49 44 21  ("ANDROID!")
```