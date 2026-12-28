# OpenCore Legacy Patcher

![OpenCore Patcher Logo](images/OC-Patcher.png)

---

## What is OCLP?

OpenCore Legacy Patcher (OCLP) is a Python project built around [Acidanthera's OpenCorePkg](https://github.com/acidanthera/OpenCorePkg) and [Lilu](https://github.com/acidanthera/Lilu). It helps supported and unsupported Macs run macOS and unlock features that Apple no longer provides on older hardware.

The project was originally created and maintained by Dortania to extend the useful life of older Macs. It enables many Macs from 2007 onward to install and run newer macOS releases, including Big Sur and later versions.

### Original purpose: older genuine Macs

- Adds patches that allow older Macs to run macOS versions no longer officially supported by Apple.
- Provides boot patches and kernel extensions (kexts) to address graphics, Wi-Fi, USB and other hardware compatibility issues.

### Later use: Hackintosh systems

OCLP's patching system is also used by Hackintosh users to enable unsupported hardware, including:

- Graphics patches for older GPUs and some AMD GPUs.
- Wi-Fi and Bluetooth compatibility patches.
- USB device compatibility patches.

Combined with OpenCore, OCLP helps older Macs and Hackintosh systems run newer macOS versions more reliably. Its patching process is independent of the bootloader; both Clover and OpenCore can be used.

---

## Modified OpenCore Legacy Patcher

Visit the [modified OCLP releases by JeoJay](https://github.com/JeoJay127/OCLP-X/releases) and download `OpenCore-Patcher.pkg`.

You can follow the repository to receive updates based on newer official releases.

---

## Key features of the official OCLP project

- Supports macOS Big Sur, Monterey, Ventura, Sonoma and Sequoia.
- Supports native OTA (over-the-air) system updates.
- Compatible with Penryn and newer Mac models.
- Supports WPA Wi-Fi and Personal Hotspot on BCM943224 and newer wireless chipsets.
- Supports System Integrity Protection (SIP), FileVault 2, .im4m Secure Boot and Vaulting.
- Supports Recovery OS, Safe Mode and Single-user Mode on non-native operating systems.
- Unlocks features such as Sidecar and AirPlay to Mac on supported genuine Mac hardware.
- Enables enhanced SATA and NVMe power management on non-Apple storage devices.
- Does not require firmware patches such as APFS ROM patches.
- Supports graphics acceleration for Metal and non-Metal GPUs.

---

## Additional features in the modified OCLP build

- Enhanced support for Intel wireless adapters on macOS Sequoia.
- Added support for Atheros Wi-Fi adapters and selected older Broadcom Wi-Fi device IDs.
- Added AppleHDA audio support (required by AppleALC), including macOS Tahoe 26 Beta 2 (26.0-25A5295e) and later releases.

---

## Build and run from source

See [Build and run from source](https://github.com/JeoJay127/OCLP-X/blob/main/SOURCE.md).

## Acknowledgements

- [Dortania](https://github.com/dortania) — Original creators and maintainers of OpenCore Legacy Patcher.
- [Acidanthera](https://github.com/Acidanthera) — OpenCorePkg and many core kexts and utilities.
- [zxystd](https://github.com/zxystd) — Developer of kernel extensions for Intel Wi-Fi adapters on macOS.
- Apple — macOS and the kexts, frameworks and other binaries that are reimplemented or supported on newer systems.
