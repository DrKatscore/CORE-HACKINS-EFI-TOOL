# RapidSSDT User Guide

- [1. Bootloader compatibility](#1-bootloader-compatibility)
- [2. Extract this computer's DSDT and SSDT](#2-extract-this-computers-dsdt-and-ssdt)
- [3. Determine which SSDTs are required](#3-determine-which-ssdts-are-required)
- [4. Create SSDT patches](#4-create-ssdt-patches)
- [5. Generate a complete set of platform SSDTs](#5-generate-a-complete-set-of-platform-ssdts)
- [6. Merge SSDT patches into an EFI](#6-merge-ssdt-patches-into-an-efi)
- [7. Detailed patch guides](#7-detailed-patch-guides)
- [8. Acknowledgements](#8-acknowledgements)

## Get the latest RapidSSDT release

Download the latest version from [RapidSSDT Releases](https://github.com/JeoJay127/RapidSSDT/releases).

## 1. Bootloader compatibility

RapidSSDT is designed around ACPI and SSDT patches rather than a specific bootloader.

- **OpenCore (recommended):**
  - Designed for OpenCore's ACPI loading mechanism.
  - Generated SSDTs can be placed in `EFI/OC/ACPI`.
  - Patch names and structure follow common OpenCore conventions.
- **Clover (legacy):**
  - Supports Clover's ACPI patch loading method.
  - Generated SSDTs can be placed in `EFI/CLOVER/ACPI/patched`.
  - Intended for older systems that still use Clover.

## 2. Extract this computer's DSDT and SSDT

### Important

Re-extract the ACPI tables and regenerate patches after any of the following changes, as they may significantly alter the computer's ACPI tables, especially SystemMemory regions:

- Updating the BIOS.
- Changing BIOS settings.
- Changing hardware or memory configuration.

### 2.1 Extract from Windows (recommended)

Boot Windows through its native Windows Boot Manager. If you boot Windows through a third-party bootloader such as OpenCore, the extracted ACPI tables may already contain injected patches and may not be the original firmware tables.

Open RapidSSDT, run `rapidssdt.exe`, and select **Dump ACPI**.

<img src="images/dump-win-1.png" alt="Dump ACPI on Windows" width="100%" />

By default, the extracted files are saved in the `ACPIs` folder on the Desktop. RapidSSDT automatically selects this folder for subsequent patching, so you do not need to select it manually.

<img src="images/dump-win-2.png" alt="ACPI extraction output" width="100%" />

### 2.2 Extract from Linux (optional)

If Linux is already installed, select **Dump ACPI** and enter your sudo password when prompted. Installing Linux solely to extract ACPI tables is generally not recommended.

<img src="images/dump-linux-1.png" alt="Dump ACPI on Linux" width="100%" />

<img src="images/dump-linux-2.png" alt="Linux extraction output" width="100%" />

### 2.3 Extract from macOS (not recommended)

Extracting ACPI tables from macOS is not recommended because OpenCore may already have injected ACPI patches during boot. The extracted tables may therefore not match the original firmware tables.

## 3. Determine which SSDTs are required

Use the official [Dortania ACPI guide](https://dortania.github.io/Getting-Started-With-ACPI/) and the RapidSSDT platform patch list. Select the CPU vendor, platform type and generation that match your computer.

## 4. Create SSDT patches

1. Select the ACPI tables extracted from your computer, or select ACPI files supplied for another computer.
2. Open the relevant functional or device patch.
3. Enter any required ACPI path, UID or device ID.
4. Run the patch and review the generated results.
5. Select the target `config.plist` and merge the patch entries.

Use the dedicated guides under the SSDT section for brightness, audio IRQ, device disabling, platform presets and GPU spoofing.

## 5. Generate a complete set of platform SSDTs

Open **Platform Patches** and choose the matching CPU vendor, platform type and generation. The tool lists the core, recommended and optional SSDTs.

- Core patches are required.
- Recommended patches address common functionality issues.
- Optional patches should be selected only when they apply to your hardware.

You can generate customized SSDTs from your own ACPI tables or generate generic prebuilt SSDTs based on the official guide.

## 6. Merge SSDT patches into an EFI

1. Select the target EFI's `config.plist`.
2. Review the patch entries that will be added, replaced or removed.
3. Merge the config.
4. Review the resulting ACPI entries and copy the generated AML files into the target EFI if automatic overwrite is not enabled.
5. Keep a backup of the original EFI before testing.

## 7. Detailed patch guides

- [Display brightness patch](亮度补丁.md)
- [Preferences](偏好设置.md)
- [Audio IRQ / HPET patch](声卡补丁.md)
- [Disable PCI devices](屏蔽设备.md)
- [Platform SSDT presets](平台补丁.md)
- [GPU device-ID spoofing](显卡仿冒.md)

## 8. Acknowledgements

RapidSSDT builds on the ACPI knowledge and examples published by the Hackintosh community, including [Acidanthera](https://github.com/acidanthera) and [Dortania](https://github.com/dortania).
