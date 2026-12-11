#!/usr/bin/env bash
# Package Image.gz as the Android boot image used by the Kirin 659 kernel partition.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KERNEL="${1:-$ROOT/ack/out/arch/arm64/boot/Image.gz}"
OUT_DIR="${2:-$ROOT/out_images}"

if [ ! -f "$KERNEL" ]; then
  echo "kernel image not found: $KERNEL" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"

# Same addresses and page size as the stock 4.9 Kirin 659 kernel image.
# kernel_addr = 0x00478000 + 0x00008000 = 0x00480000
# ramdisk_addr = 0x00478000 + 0x0ff88000 = 0x10400000
# second_addr = 0x00478000 + 0x00e88000 = 0x01300000
# tags_addr = 0x00478000 + 0x07988000 = 0x07e00000
OFFSETS=(
  --base 0x00478000
  --kernel_offset 0x00008000
  --ramdisk_offset 0x0ff88000
  --second_offset 0x00e88000
  --tags_offset 0x07988000
  --pagesize 2048
  --header_version 0
)

CMDLINE_COMMON='loglevel=4 coherent_pool=512K page_tracker=on slub_min_objects=12 unmovable_isolate1=2:192M,3:224M,4:256M printktimer=0xfff0a000,0x534,0x538 buildvariant=user console=ttyAMA0,115200 earlycon=pl011,0xfdf02000 ignore_loglevel keep_bootcon'

build_one() {
  local mode="$1" out="$2"
  python3 "$ROOT/tools/mkbootimg" \
    --kernel "$KERNEL" \
    "${OFFSETS[@]}" \
    --cmdline "$CMDLINE_COMMON androidboot.selinux=$mode" \
    --output "$out"
  local size
  size=$(stat -c '%s' "$out")
  if [ "$size" -gt $((24 * 1024 * 1024)) ]; then
    echo "image too large for kernel partition: $out ($size bytes)" >&2
    exit 1
  fi
  echo "built $out ($size bytes)"
}

build_one enforcing "$OUT_DIR/Phenix_6.1_enforcing.img"
build_one permissive "$OUT_DIR/Phenix_6.1_permissive.img"

ls -lh "$OUT_DIR"/*.img