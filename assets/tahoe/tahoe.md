## 1. OpenCore adjustments required for macOS Tahoe 26

Follow these checks before installing:

1. Update OpenCore to version 1.0.7 or later. Keep essential kexts, including Lilu, up to date. The versions bundled with the current RapidEFI release are already current.

2. macOS Tahoe 26 changes USB port definitions. Use a USB driver that is compatible with Tahoe 26. Choose one of these options:
   - The bundled `USBInjectAll.kext` version 1.0 supports Tahoe 26. When using the generic USB driver during installation and troubleshooting, do not replace this kext unnecessarily; doing so may cause USB boot problems.
   - The bundled `USBToolBox.kext` version 1.2.0 supports Tahoe 26. You only need a customized `UTBMap.kext` created with USBToolBox. Do not replace `USBToolBox.kext` unnecessarily.

3. If you use AMD Ryzen integrated graphics, consider disabling `NootedRed.kext` and `NootRX.kext` during installation. Enable the required driver after macOS has been installed successfully.

---

## 2. Which platforms support macOS Tahoe 26?

### Intel platforms

- 4th-generation Haswell and newer.
- Most Pentium and Celeron CPUs do not support the AVX2 instruction set. Their graphics may require OCLP patches, which are not currently available for Tahoe 26.
- Haswell integrated graphics cannot currently be patched with OCLP for Tahoe 26. Use a natively supported AMD GPU instead, such as an RX 460, RX 550 or newer.

### AMD platforms

- Ryzen 1000–9000 series.
- Ryzen integrated graphics: NootedRed supports Ryzen 1xxx (Athlon Silver/Gold) through Ryzen 5xxx and the 7x30 series.
- Ryzen systems using a discrete GPU can use a natively supported AMD card such as an RX 460, RX 550 or newer.

**Important:** 3rd-generation and older platforms such as X79 lack AVX2. Their GPUs require patches, and OCLP does not currently support those patches. Graphics may therefore be unavailable on these platforms.

---

## 3. Which graphics cards support macOS Tahoe 26?

1. **Intel integrated graphics:** 6th-generation Skylake through 10th-generation. Skylake graphics may need to be spoofed as HD 630.
2. **AMD discrete graphics:** RX 460, RX 550 and newer supported models.
3. **AMD Ryzen integrated graphics:** Ryzen 1xxx (Athlon Silver/Gold) through Ryzen 5xxx and the 7x30 series, using NootedRed.

**NVIDIA graphics are not currently supported**, including Kepler and 10-series or newer cards. OCLP patches are not currently available for these cards on Tahoe 26.

---

## 4. Which Wi-Fi adapters support macOS Tahoe 26?

### Intel Wi-Fi

Choose only one of the following methods. Do not use both at the same time.

- **Option 1:** Use the Intel `itlwm.kext` driver by zxystd with the HeliPort client. HeliPort is optional, but it makes configuring Wi-Fi credentials easier.
- **Option 2:** Apply the Wi-Fi patch using the [modified OCLP-X 2.7.0 release](https://github.com/JeoJay127/OCLP-X/releases/tag/2.7.0), or a compatible newer release.

### Broadcom Wi-Fi

Use the [modified OCLP-X release](https://github.com/JeoJay127/OCLP-X/releases/tag/2.7.0) to apply the required Wi-Fi patch.

### USB Wi-Fi

Some USB Wi-Fi adapters may work with their matching macOS driver and client application. Compatibility depends on the exact adapter.

---

## 5. Audio issues on macOS Tahoe 26

### AppleALC.kext

Starting with macOS Tahoe 26 Beta 2, Apple removed the system `AppleHDA.kext`. As a result, AppleALC-based audio may stop working.

Use the [modified OCLP-X release](https://github.com/JeoJay127/OCLP-X/releases/tag/2.7.0) to restore the required AppleHDA support. This may restore audio on hardware that worked with AppleALC on macOS Sequoia and earlier.

### VoodooHDA.kext

VoodooHDA is a general-purpose audio driver. You can use Hackintool to install it as a system extension and then restart.

However, VoodooHDA may cause electrical noise or loud audio pops during startup. It is generally not recommended. Consider it only when AppleALC does not support your audio device or is very difficult to configure.

### USB audio

USB audio devices are often plug-and-play. Consider a USB audio adapter if the onboard audio is difficult to configure or unsupported.

---

## 6. Sequoia works, but Tahoe 26 hangs during boot

If macOS Tahoe 26 hangs during startup:

1. First check Lilu (make sure it is up to date) and USB compatibility. Review the recommendations in Section 1.
2. If you applied an OCLP Wi-Fi patch and your wired network adapter is from the RTL8125 series, the kernel block patch for `com.apple.driver.AppleEthernetRL` may be required. Recent RapidEFI builds add this automatically.

---

## 7. macOS Tahoe 26 freezes during use

Possible causes include:

1. **Ethernet driver issues.** For example, `AppleIGC.kext` may cause problems, including on older macOS releases. If you use a newer kext, check whether VT-d needs to be enabled in your motherboard BIOS.
2. **Blacklisted NVMe SSDs.** Some Samsung, Micron and SK hynix NVMe drives may have compatibility issues.
