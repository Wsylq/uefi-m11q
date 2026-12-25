# Samsung Galaxy M11 (`m11q`) platform

This package targets the Samsung Galaxy M11 SM-M115F, Qualcomm SDM450 / MSM8953
(`qcom,msm-id = <0x152 0>`). The platform values are based on the live device
tree and read-only `/proc/iomem` observations recorded in the companion
`m11q-ios` repository. The first milestone is a vendor-free build; no
successful hardware boot is claimed.

## Platform shape

- `m11q.dsc` is standalone and includes `QcomPkg/QcomPkg.dsc.inc` only. It
  does not include `BlackboltPkg.dsc.inc`, `Msm8953Pkg.dsc.inc`, or another
  board package.
- No `Binaries/` DXEs or vendor raw files are included. `Include/RAW.inc` is
  comments-only.
- `SimpleFbDxe` is configured to publish a GOP over the ABL-initialized
  720x1560 framebuffer. The framebuffer stride observed in the live tree
  differs from a simple `width * 4` assumption and remains to be checked.
- The UEFI FD is 3 MiB at `0x9C000000`; the stack begins at `0x9C390000`.
- FDT DRAM starts at `0x10000000` and has a declared span of `0xF0000000`.
  `M11qBootMemoryDxe` only adds GCD ranges still marked non-existent, subtracts
  fixed `/reserved-memory` entries, aligns to 2 MiB, and caps additions at
  3 GiB below 4 GiB. The `0x84A00000..0x8EEFFFFF` protected/reserved interval
  is intentionally not handed to the OS.
- The device has eight Cortex-A53 cores in MPIDR groups `0..3` and `0x100..103`,
  an ARM GIC-400/GICv2 at `0x0B000000` / `0x0B002000`, and a 19.2 MHz architected
  timer. PCDs and the companion UniXNU ArmCpu implementation have not been
  validated by a firmware build or on-device interrupt testing yet.

## Boot image

`Resources/Configs/m11q.toml` requests an Android boot header v1, 2048-byte
pages, a gzip-compressed kernel field, and an appended DTB. The stock m11q
image uses header v2. ABL acceptance of this v1 image and the load addresses
have not been verified. The generated DTB sources are
`Resources/DTBs/m11q.dts` and `msm8953.dtsi`; the standalone builder compiles
them with `dtc` if the board DTB is absent.

## First milestone contents

The DSC/FDF integrates UniXNU, UniXNU DXE, UniXNU RAM disk, DarwinBoot, the
standard UEFI core, and the Qcom/Silicium package components. `PcdBuildXblHobs`
is disabled because this build has no matching stock vendor DXE stack. The
presence of a component in the build files does not establish that the driver
works on m11q.

`ConfigurationMapLib` intentionally avoids copying the previous platform's
XBL/TZ physical addresses. The minimal configuration entries and
`HAS_PSCI_MEMPROTECT_FAILING_ERRATA=0` are assumptions pending target-specific
verification.

## Build

```sh
./setup_env.sh -p apt
./build_uefi.py -d m11q -r RELEASE
```

Expected outputs:

```text
Build/m11qPkg/RELEASE_CLANGPDB/FV/SILICIUM_UEFI.fd
Mu-m11q.img
```

The integrated UniXNU CI uses the device repo's preflight DTB compiler and
produces the `Mu-m11q.img` artifact. A successful CI build is still only a
build result, not hardware validation.

## Verification gaps

1. Build with the pinned EDK II/Mu submodules and resolve all DSC/FDF/PCD
   compatibility errors.
2. Verify FD size/address and boot-image geometry, including v1 plus appended
   DTB behavior, without writing to the phone.
3. Before any authorized device test, prepare and verify backups and a recovery
   path. Samsung ABL has no fastboot boot mode.
4. Capture serial output and validate GICv2 startup, FDT memory additions,
   framebuffer layout, RAM-disk discovery, and DarwinBoot/XNU handoff.

Never write, format, repartition, or wipe the physical microSD. Never write
EFS/sec_efs or recovery-critical partitions. No device flashing is authorized
by this package or its build scripts.
