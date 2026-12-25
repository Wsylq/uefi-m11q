# uefi-m11q

Vendor-free UEFI platform work for the Samsung Galaxy M11 (SM-M115F, codename
`m11q`), based on Qualcomm SDM450 / MSM8953 and integrated with UniXNU.
The board package is `Platforms/Samsung/m11qPkg`; its current implementation
and unverified areas are documented in
[`PORTING.md`](Platforms/Samsung/m11qPkg/PORTING.md).

This repository is a Project Mu / Project Silicium firmware tree. The m11q
platform is standalone: it uses `!include QcomPkg/QcomPkg.dsc.inc` and does not
include another board's platform DSC or vendor DXEs. The first milestone aims
to produce a firmware FD and a boot image; it is not yet validated on the
phone.

## Build

For the UnixNU-integrated build, use the m11q device repository and its pinned
UniXNU framework, as described in that repository's `README.md` and CI
workflow. For the standalone Mu-Silicium build, initialize the required
submodules and run:

```sh
./setup_env.sh -p apt
./build_uefi.py -d m11q -r RELEASE
```

The standalone outputs are `Build/m11qPkg/RELEASE_CLANGPDB/FV/SILICIUM_UEFI.fd`
and `Mu-m11q.img`. `Resources/Configs/m11q.toml` selects Android boot header
version 1 and appends the FDT compiled from `Resources/DTBs/m11q.dts`.

## Safety and limits

The connected target has Samsung ABL and no fastboot boot path. Do not treat
the build output as safe to flash: no phone flashing is part of this project.
Any later device test requires verified backups and a separately reviewed
recovery procedure. Never write the physical microSD card, EFS/sec_efs, or
recovery-critical partitions. Do not copy `Binaries/` content from another
board into this vendor-free platform.

The platform and boot-image geometry are still bring-up hypotheses. In
particular, Samsung ABL acceptance of the v1 image with appended DTB, GICv2
operation, memory publication, framebuffer stride, and XNU handoff have not
been confirmed on hardware.

## Repository notes

- [Build instructions](Building.md)
- [m11q platform port](Platforms/Samsung/m11qPkg/PORTING.md)
- [Existing device status](Status.md)
- [UniXNU firmware integration](https://unixnu.com/porting/uefi-firmware)

## License

Upstream Project Mu / Project Silicium license terms apply to their respective
files. New platform glue follows the license headers of the source files it
extends.
