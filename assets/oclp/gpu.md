## Important notes before GPU root patching

1. Starting with macOS Sequoia 15.x, GPUs based on the 3802 framework may require [MetallibSupportPkg](https://github.com/dortania/MetallibSupportPkg/releases). When the Mac is connected to the internet, OCLP can handle this dependency automatically.
2. The original guide, last reviewed in May 2026, reported that OCLP did not yet provide GPU patches for macOS Tahoe 26. Check the latest OCLP release notes before attempting a Tahoe 26 root patch.
3. If downloads fail because of network restrictions, download the matching package in advance from the official release page.

### GPUs based on 3802

**NVIDIA**
- Kepler (GeForce GTX 600–700 series)

**Intel**
- Ivy Bridge (HD 4000 series)
- Haswell (Iris / HD 4000–5000 series)

### AMD legacy GCN GPUs with Metal support

Starting with macOS Ventura 13.x, root patching for older AMD GCN GPUs with Metal support may require Apple's [Kernel Debug Kit (KDK)](https://developer.apple.com/download/all/?q=Kernel%20Debug%20Kit).

If the system cannot connect to the internet, download the KDK that most closely matches the installed macOS version and install it before running root patching.

Examples include:
- AMD FirePro D300 / D500 / D700 (Mac Pro 6,1)
- AMD Radeon R9 M290 / M295X (iMac 2014–2015)
- AMD Radeon R9 M380 / M390 / M395 / M395X (iMac 2015)
- AMD Radeon R9 M370X (MacBook Pro 2015)

Make sure the KDK matches the Mac model and macOS version. An incompatible KDK may cause root patching to fail.

---

# GPUs requiring patches by macOS version

The GPU families below are no longer supported natively by the listed macOS releases. They may require an OCLP Root Volume Patch.

## macOS Sequoia 15 (2024)

**NVIDIA**
- Tesla (GeForce 8000–300 series)
- Kepler (GeForce 600–800 series)

**AMD**
- TeraScale (Radeon 2000–6000 series)
- GCN 1–3 (Radeon HD 7000 through R9 series)
- Polaris (RX 400 / RX 500 series) when the CPU does not support AVX2
- AMD Navi (RX 5000–6000 series) when the CPU does not support AVX2

**Intel**
- Iron Lake (1st-generation Core graphics; Arrandale mobile CPUs only)
- Sandy Bridge (HD 3000 series)
- Ivy Bridge (HD 4000 series)
- Haswell (HD 4400, HD 4600 and Iris 5000 series)
- Broadwell (HD 6000 series)
- Skylake (HD 500 series)

## macOS Sonoma 14 (2023)

**NVIDIA:** Tesla (8000–300 series), Kepler (600–800 series).

**AMD:** TeraScale (2000–6000 series), GCN 1–3 (7000–R9 series), Polaris (RX 400 / RX 500 when the CPU lacks AVX2), and AMD Navi (RX 5000–6000 when the CPU lacks AVX2).

**Intel:** Iron Lake (Arrandale mobile only), Sandy Bridge (HD 3000), Ivy Bridge (HD 4000), Haswell (HD 4400 / HD 4600 / Iris 5000), Broadwell (HD 6000) and Skylake (HD 500).

## macOS Ventura 13 (2022)

**NVIDIA:** Tesla (8000–300 series), Kepler (600–800 series).

**AMD:** TeraScale (2000–6000 series), GCN 1–3 (7000–R9 series), Polaris (RX 400 / RX 500 when the CPU lacks AVX2), and AMD Navi (RX 5000–6000 when the CPU lacks AVX2).

**Intel:** Iron Lake (Arrandale mobile only), Sandy Bridge (HD 3000), Ivy Bridge (HD 4000), Haswell (HD 4400 / HD 4600 / Iris 5000), Broadwell (HD 6000) and Skylake (HD 500).

## macOS Monterey 12 (2021)

**NVIDIA:** Tesla (8000–300 series), Kepler (600–800 series).

**AMD:** TeraScale (2000–6000 series).

**Intel:** Iron Lake (Arrandale mobile only), Sandy Bridge (HD 3000) and Ivy Bridge (HD 4000).

## macOS Big Sur 11 (2020)

**NVIDIA:** Tesla (8000–300 series).

**AMD:** TeraScale (2000–6000 series).

**Intel:** Iron Lake (Arrandale mobile only) and Sandy Bridge (HD 3000).

---

## Summary

1. Big Sur and later do not natively support NVIDIA Tesla or AMD TeraScale GPUs; OCLP patches are required.
2. Monterey and later dropped native support for Intel Ivy Bridge (HD 4000) and older GPUs; OCLP patches are required.
3. Ventura, Sonoma and Sequoia also dropped support for NVIDIA Kepler (GTX 600–700) and AMD GCN 1–3 (HD 7000–R9); OCLP patches are required.
4. AMD Navi (RX 5000–6000) may not work on 2008–2012 Mac Pro systems running Ventura or later when the CPU lacks AVX2. The original guide recommends temporarily disabling AMD GPU acceleration with `-amd_no_dgpu_accel`, applying OCLP patches, removing the boot argument and restarting.
5. Polaris (RX 400 / RX 500) may need the same temporary AMD acceleration workaround on CPUs without AVX2, followed by OCLP patching.

---

## OCLP patching procedure

![OCLP step 1](images/oclp-1.png)

![OCLP step 2](images/oclp-2.png)

### 1. Temporarily disable SIP and AMFI

In `NVRAM -> Add -> 7C436110-AB2A-4BBB-A880-FE41995C9F82`:

- Set `csr-active-config` to `03080000` (or `FF0F0000` to disable SIP completely).
- Disable AMFI with the boot argument `amfi=0x80`, or use AMFIPass.kext version 1.4.1 or later. The original guide also mentions `amfi_get_out_of_my_way=0x1` for completely disabling AMFI.
- Set `Misc -> Security -> SecureBootModel` to `Disabled`.
- Turn off FileVault in System Settings -> Privacy & Security -> FileVault.
- To avoid a separate Reset NVRAM step, add `boot-args` and `csr-active-config` under `NVRAM -> Delete -> 7C436110-AB2A-4BBB-A880-FE41995C9F82`.
- Restart once so the changes take effect.

### 2. Download OCLP

Download [OpenCore-Patcher.pkg](https://github.com/JeoJay127/OCLP-X/releases). Depending on your network, you may need an alternative connection to reach the release.

### 3. Download required support packages

Follow the requirements above:
- For macOS versions earlier than Sequoia 15.x, MetallibSupportPkg is not required by this guide.
- Download the matching Kernel Debug Kit if required:
  - [Apple Kernel Debug Kit](https://developer.apple.com/download/all/?q=Kernel%20Debug%20Kit) (Apple account sign-in may be required).
  - [Dortania KDK Support Packages](https://github.com/dortania/KdkSupportPkg/releases).

### 4. Install OCLP

Install [OpenCore-Patcher.pkg](https://github.com/JeoJay127/OCLP-X/releases). If macOS blocks the package, allow the installation in System Settings -> Privacy & Security. The original guide also documents this Terminal command:

```bash
sudo spctl --master-disable
```

### 5. Apply the root patches

Open OpenCore Patcher, select **Post-Install Root Patch**, then **Start Root Patching**. Wait for the process to finish and restart.

---

## Common OCLP issues

### 1. macOS says OpenCore-Patcher.pkg is damaged or cannot be verified

This may appear as “OpenCore-Patcher.pkg is damaged” or a warning that Apple cannot verify the package.

Try:
1. Allow the installation in System Settings -> Privacy & Security.
2. Alternatively, use the Terminal command shown in Step 4.

### 2. Start Root Patching is greyed out

Check that:
- SIP and AMFI are disabled as required.
- Your GPU or Wi-Fi device is included in the OCLP support list.
- The spoofed `device-id` for a GPU or `IOName` for Wi-Fi is correct.

### 3. OCLP reports that an internet connection is required

You may need a working internet connection or to download the matching [Kernel Debug Kit](https://developer.apple.com/download/all/?q=Kernel%20Debug%20Kit) and, where required, [MetallibSupportPkg](https://github.com/dortania/MetallibSupportPkg/releases) in advance. Install the downloaded packages, then run OCLP again.

### 4. The system cannot boot after root patching

Check the AMFI and kernel-block configuration, along with the required kexts and patches. If the system will not boot normally, try the `-x` safe-mode boot argument. If safe mode also fails, start macOS Recovery and use Terminal to remove the OCLP patches and restore the pre-patch state.

See the official [OCLP troubleshooting guide](https://dortania.github.io/OpenCore-Legacy-Patcher/TROUBLESHOOTING.html#stuck-on-boot-after-root-patching).

### 5. Older AMD TeraScale GPUs have no QE/CI acceleration after patching on Mojave or Catalina

For older cards such as the HD 5770, the original guide recommends using the OCLP 0.4.3 TUI (Terminal) version if the graphical interface crashes because graphics acceleration is unavailable. In its Settings, enable **Allow Accel on 10.14/15**, then apply the patches.

### 6. More information

See the [official OCLP guide](https://dortania.github.io/OpenCore-Legacy-Patcher/START.html).
