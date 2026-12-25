##
#  SPDX-License-Identifier: BSD-2-Clause-Patent
##
[Defines]
  PLATFORM_NAME                  = m11q
  PLATFORM_GUID                  = E0C2F0D4-4E0E-4420-B70D-68270A30CD4F
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010005
  OUTPUT_DIRECTORY               = Build/m11qPkg
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = RELEASE|DEBUG
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = m11qPkg/m11q.fdf
  USE_CUSTOM_DISPLAY_DRIVER      = 0
  USE_PHYSICAL_TIMER             = 1
  HAS_ACTLR_EL1_UNIMPLEMENTED_ERRATA         = 0
  HAS_AMCNTENSET0_EL0_UNIMPLEMENTED_ERRATA   = 0
  HAS_GIC_V3_WITHOUT_IRM_FLAG_SUPPORT_ERRATA = 0
  HAS_PSCI_MEMPROTECT_FAILING_ERRATA         = 0

!include QcomPkg/QcomPkg.dsc.inc

[PcdsFixedAtBuild]
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x10000000
  gArmPlatformTokenSpaceGuid.PcdCPUCoresStackBase|0x9C390000
  gArmPlatformTokenSpaceGuid.PcdCPUCorePrimaryStackSize|0x40000

  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemManufacturer|"Samsung"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemModel|"Galaxy M11"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailModel|"SM-M115F"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemRetailSku|"SM-M115F_m11q"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosSystemBoardModel|"SM-M115F"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosProcessorModel|"Snapdragon 450"
  gSiliciumPkgTokenSpaceGuid.PcdSmbiosProcessorPartNumber|"SDM450"

  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferWidth|720
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferHeight|1560
  gSiliciumPkgTokenSpaceGuid.PcdFrameBufferColorDepth|32

  gQcomPkgTokenSpaceGuid.PcdPlatformType|"LA"
  gQcomPkgTokenSpaceGuid.PcdBuildXblHobs|FALSE

  gArmPlatformTokenSpaceGuid.PcdCoreCount|8
  gArmPlatformTokenSpaceGuid.PcdClusterCount|2
  gArmTokenSpaceGuid.PcdGicDistributorBase|0x0B000000
  gArmTokenSpaceGuid.PcdGicInterruptInterfaceBase|0x0B002000
  gArmTokenSpaceGuid.PcdArmArchTimerSecIntrNum|1
  gArmTokenSpaceGuid.PcdArmArchTimerIntrNum|2
  gArmTokenSpaceGuid.PcdArmArchTimerVirtIntrNum|3
  gArmTokenSpaceGuid.PcdArmArchTimerHypIntrNum|4

[LibraryClasses]
  MemoryMapLib|m11qPkg/Library/MemoryMapLib/MemoryMapLib.inf
  ConfigurationMapLib|m11qPkg/Library/ConfigurationMapLib/ConfigurationMapLib.inf
  UniXNULib|UniXNUPkg/Library/UniXNULib/UniXNULib.inf
  FdtLib|MdePkg/Library/BaseFdtLib/BaseFdtLib.inf

[Components]
  m11qPkg/Drivers/M11qBootMemoryDxe/M11qBootMemoryDxe.inf
  UniXNUPkg/Application/UniXNU/UniXNU.inf
  UniXNUPkg/Driver/UniXNUDxe/UniXNUDxe.inf
  UniXNUPkg/Driver/UniXNURamDiskDxe/UniXNURamDiskDxe.inf
  DarwinBootPkg/Driver/DarwinBoot.inf
