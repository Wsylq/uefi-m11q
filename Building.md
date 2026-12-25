# Building m11q firmware

## Standalone Mu-Silicium build

Use a Linux build host with the packages and EDK II prerequisites installed by
`setup_env.sh`. From the firmware repository:

```sh
./setup_env.sh -p apt
./build_uefi.py -d m11q -r RELEASE
```

The platform settings are in `Platforms/Samsung/m11qPkg/DeviceBuild.py` and
`Resources/Configs/m11q.toml`. The build uses the standalone
`Platforms/Samsung/m11qPkg/m11q.dsc`, which includes
`QcomPkg/QcomPkg.dsc.inc`; it does not depend on another device's DSC.

Expected outputs:

```text
Build/m11qPkg/RELEASE_CLANGPDB/FV/SILICIUM_UEFI.fd
Mu-m11q.img
```

The FD is configured at `0x9C000000` with size `0x300000`. When
`Resources/DTBs/m11q.dtb` is absent, `build_uefi.py` compiles it from
`Resources/DTBs/m11q.dts` and `msm8953.dtsi` using `dtc`.

## UniXNU-integrated build

The device repository drives the integrated build and supplies the iOS
profile, kernel configuration, payload, and generated build-tree DTB. Follow
the `m11q-ios` repository's build instructions and CI workflow; do not run the
standalone platform builder as a substitute for the integrated release.

## Hardware status and safety

These are build instructions, not a device flashing procedure. Samsung ABL on
the target does not provide fastboot boot. Do not flash the resulting image
without a separately reviewed, explicitly authorized recovery plan and
verified backups. Never write to the microSD, EFS/sec_efs, or
recovery-critical partitions. The header-v1 plus appended-DTB combination is
not yet confirmed to be accepted by m11q ABL.
