# Firmware repository guide

This checkout contains platform packages for multiple devices. The m11q work
is specifically for the Samsung Galaxy M11 (SM-M115F, `m11q`), Qualcomm
SDM450/MSM8953. Do not assume another platform's addresses, drivers, or boot
method apply to m11q.

## Read first

| Task | Required reading |
| --- | --- |
| m11q changes | `Platforms/Samsung/m11qPkg/PORTING.md`, this file |
| m11q build | `Building.md`, `Resources/Configs/m11q.toml` |
| m11q memory/GIC | `Platforms/Samsung/m11qPkg/Library/MemoryMapLib/MemoryMapLib.c`, `Resources/DTBs/m11q.dts`, `Resources/DTBs/msm8953.dtsi` |
| Device contract | sibling `m11q-ios/board.toml` and `dts/m11q.dts` when available |
| Shared build | `Silicon/Qualcomm/QcomPkg/QcomPkg.dsc.inc`, `Silicon/Silicium/SiliciumPkg/SiliciumPkg.dsc.inc` |

## Rules

- Keep `m11qPkg` standalone. Its DSC must include `QcomPkg/QcomPkg.dsc.inc`;
  do not include `BlackboltPkg.dsc.inc`, `Msm8953Pkg.dsc.inc`, or another
  board package.
- Do not add binaries or raw vendor firmware from another board. Keep
  `m11qPkg/Include/RAW.inc` comments-only unless a separately authorized,
  m11q-specific input is reviewed.
- Treat the device FDT and recorded live hardware observations as the source
  for addresses. Document uncertain values as uncertain; do not convert
  placeholders into hardware claims.
- Do not flash a phone as part of a build task. Samsung ABL has no fastboot
  boot path. Any later test requires explicit authorization, verified backups,
  and a reviewed recovery procedure.
- Never write, format, repartition, or wipe the physical microSD card. Never
  write EFS/sec_efs or recovery-critical partitions.
- Preserve unrelated platform history and user changes. Do not use destructive
  git reset/checkout/clean operations.

## Current m11q boundary

`m11qPkg` is intended to build a 3 MiB FD at `0x9C000000`, publish FDT-described
RAM, and package the existing UniXNU/DarwinBoot path. It is not hardware
validated. Android boot-header compatibility, secondary-core startup, GICv2,
memory-map behavior, framebuffer stride, and XNU handoff remain bring-up
items.
