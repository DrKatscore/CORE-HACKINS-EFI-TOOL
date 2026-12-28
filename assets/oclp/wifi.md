# Wi-Fi support in macOS

## Supported Wi-Fi families

The following families have macOS driver or patch support:

1. **Intel Wi-Fi** — see the [Intel Wi-Fi compatibility list](https://openintelwireless.github.io/itlwm/Compat.html).
2. **Broadcom Wi-Fi** — see the [Broadcom supported chipsets list](https://dortania.github.io/Wireless-Buyers-Guide/unsupported.html#supported-chipsets).
3. **Qualcomm Atheros Wi-Fi** — see the [Atheros supported chipsets list](https://dortania.github.io/Wireless-Buyers-Guide/unsupported.html#supported-chipsets).

## Unsupported adapters

The following devices are not supported by macOS as PCIe Wi-Fi adapters:

- Realtek PCIe Wi-Fi adapters (this does not include USB adapters).
- TP-Link PCIe Wi-Fi adapters (this does not include USB adapters).
- Some Broadcom chipsets, including BCM4312, BCM4313, BCM4356, BCM43142 and BCM43228.
- Qualcomm Atheros AR5424.

---

## Notes for RapidEFI users

1. RapidEFI provides configuration choices for Intel, Broadcom and Atheros Wi-Fi. Select the matching adapter family and model; the tool applies the required kexts and patches automatically. Newer macOS versions may still require OCLP.
2. Intel and Broadcom Wi-Fi selections also add the matching Bluetooth drivers automatically. Atheros Bluetooth drivers must be selected separately in the Bluetooth section.
3. The sections below explain the driver approaches for reference.

---

# Intel Wi-Fi

Thanks to [zxystd](https://github.com/zxystd) for the Intel wireless drivers. Download releases from [OpenIntelWireless / itlwm](https://github.com/OpenIntelWireless/itlwm/releases).

There are two main driver methods. **Choose one method only; do not install both at the same time.**

## Method 1: AirportItlwm

Use [AirportItlwm](https://github.com/OpenIntelWireless/itlwm/releases). In RapidEFI, select the matching driver in the Wi-Fi section; the required kexts and patches are added automatically.

1. Remove all drivers and patches belonging to Method 2 before using this method.
2. For macOS High Sierra 10.13 through Catalina 10.15, use the AirportItlwm build for your macOS version and add the Force patch shown below.

   Add the patch under **Kernel -> Force**:

   ![IO80211 Force patch](images/io80211-force.png)

3. For macOS Big Sur 11 through Sonoma 14, use the AirportItlwm build that matches your macOS version.
   - Sonoma 14.4 and later: use the Sonoma 14.4 driver.
   - Sonoma 14.0–14.3: use the Sonoma 14.0 driver.
4. For macOS Sequoia 15, a native Sequoia AirportItlwm build may not be available. The documented workaround uses the Ventura AirportItlwm driver, sometimes renamed `AirportItlwm_Sequoia.kext`, together with additional kexts and patches.

For Sequoia, open your config and review these settings:

- Disable SIP by setting `csr-active-config` under `NVRAM -> Add -> 7C436110-AB2A-4BBB-A880-FE41995C9F82` to `03080000` (or `FF0F0000` to disable it completely).
- Disable AMFI with the `amfi=0x80` boot argument or AMFIPass.kext 1.4.1 or later. The original guide also lists `amfi_get_out_of_my_way=0x1` for fully disabling AMFI.
- Set `Misc -> Security -> SecureBootModel` to `Disabled`.
- Turn off FileVault in System Settings -> Privacy & Security -> FileVault.
- Under `NVRAM -> Delete -> 7C436110-AB2A-4BBB-A880-FE41995C9F82`, add `boot-args` and `csr-active-config` to avoid a separate Reset NVRAM step.
- Restart so the changes take effect.

Use the kexts shown in the image and keep their load order:

![Intel Wi-Fi Sequoia kexts](images/intel_wifi_sequoia.png)

**Note:** `AirportItlwm_Sequoia.kext` may simply be the Ventura driver renamed for clarity. The required `IOSkywalkFamily.kext` and `IO80211FamilyLegacy.kext` are available from the [OCLP-X Wi-Fi payloads](https://github.com/JeoJay127/OCLP-X/tree/main/payloads/Kexts/Wifi).

Add the required block patch under **Kernel -> Block**:

![Intel Wi-Fi block patch](images/intel_wifi_block.png)

Then install and run the [modified OpenCore Legacy Patcher](https://github.com/JeoJay127/OCLP-X/releases), select **Post-Install Root Patch -> Start Root Patching**, wait for completion and restart.

![OCLP root patching](images/oclp-2.png)

## Method 2: itlwm and HeliPort

Use [itlwm](https://github.com/OpenIntelWireless/itlwm/releases) together with the [HeliPort client](https://github.com/OpenIntelWireless/HeliPort/releases).

1. Remove all drivers and patches belonging to Method 1.
2. Add the itlwm kext and install the HeliPort client.

The unrestricted itlwm build listed by the original guide supports macOS High Sierra 10.13 through Tahoe 26.

## Method 3: device-name spoofing

Some Broadcom adapters can be spoofed using an IOName property and then patched with the official OCLP release. This method is not covered in detail here.

## Intel Bluetooth on Ventura and later

- Complete USB mapping first.
- Add the two NVRAM entries shown below under `NVRAM -> Add -> 7C436110-AB2A-4BBB-A880-FE41995C9F82`.

![Intel Bluetooth NVRAM settings](images/intel_bluetooth_nvram1.png)

Alternative settings may be required for adapters such as Intel AX200 and AX201:

![Alternative Intel Bluetooth NVRAM settings](images/intel_bluetooth_nvram2.png)

Use the kexts shown below:

![Intel Bluetooth kexts](images/intel_bluetooth.png)

Downloads:
- [BlueToolFixup.kext](https://github.com/acidanthera/BrcmPatchRAM/releases)
- [IntelBTPatcher.kext](https://github.com/OpenIntelWireless/IntelBluetoothFirmware/releases)
- [IntelBluetoothFirmware.kext](https://github.com/OpenIntelWireless/IntelBluetoothFirmware/releases)

---

# Broadcom Wi-Fi

## 1. Native-support BCM94360 family

Apple AirPort and many Fenvi BCM94360-series cards work without additional Wi-Fi drivers up to macOS Ventura 13.x. Newer macOS versions require OCLP patches.

Chipsets covered by this family include:

```
BCM943602CDP
BCM943602CD
BCM94360CD
BCM94331CD
BCM94360CS2
BCM943602CS
BCM94360CSAX
BCM94360CS
BCM94352Z
BCM94350ZAE
```

Example cards:

- **BCM94360CD (ABGN+AC):** Fenvi FV-T919 (Bluetooth 4.0), Fenvi AC1900, TP-Link Archer T9E, TP-Link Archer T8E, RNX-AC1900PCE, ASUS PCE-AC66 and ASUS PCE-AC68.
- **BCM94360CS2 (ABGN+AC):** Fenvi FV-HB1200 (Bluetooth 4.0), AWD Wireless LAN Card.
- **BCM94352 (ABGN+AC):** TP-Link Archer T6, Rosewill RNX-AC1300PCE and ASUS PCE-AC56.

For macOS Sonoma 14 through Sequoia 15, the documented setup requires disabling SIP and AMFI, adding `IOSkywalkFamily` and `IO80211FamilyLegacy`, applying the required block patch and running OCLP.

Required kexts:

![Broadcom kexts](images/broadcom-kexts.png)

Required block patch:

![Broadcom block patch](images/broadcom-block.png)

## 2. Other Broadcom adapters

Broadcom adapters outside the Apple AirPort and Fenvi native-support group generally require `AirportBrcmFixup.kext`.

- **Monterey 12 through Sequoia 15:** add the kexts in the required order and apply the block patch shown below.

  ![Broadcom kexts for Monterey and later](images/brcm-kexts.png)

  ![Broadcom block patch](images/broadcom-block.png)

- **Mojave 10.14 through Catalina 10.15:** use the kexts shown below, in the required order. A Force patch may also be needed.

  ![Broadcom kexts for Catalina](images/brcm-kexts-catalina.png)

  ![IO80211 Force patch](images/io80211-force.png)

## 3. Legacy Broadcom adapters

Older BCM4331 and BCM43224 adapters require the [corecaptureElCap and IO80211ElCap drivers](https://github.com/JeoJay127/OCLP-X/tree/main/payloads/Kexts/Wifi), followed by OCLP patching.

Keep the kext load order and select the IO80211ElCap sub-driver that matches your adapter:

![Legacy Broadcom kexts](images/monterey-atheros-kexts.png)

---

# Qualcomm Atheros Wi-Fi

The following device IDs and model families are listed in the original guide:

| Device ID | Model |
|---|---|
| 002A | AR928X |
| 002B | AR9285 |
| 002E | AR9287 |
| 001C | AR242x / AR542x |
| 0023 | AR5416 (not used by Apple) |
| 0024 | AR5418 |
| 0030 | AR93xx / AR9380 |
| 0032 | AR9485 |
| 0033 | AR958x |
| 0034 | AR9462 |
| 0036 | AR9565 |
| 0037 | AR9485 |

**Notes:**

1. These are older Atheros adapters. Their speed and user experience may be limited, so they are generally not recommended for new builds.
2. The RapidEFI Atheros driver configuration in the original guide supports up to macOS Sequoia 15.x. Monterey 12 through Sequoia 15 also require OCLP patches.

For Monterey 12 and later, use the [corecaptureElCap and IO80211ElCap drivers](https://github.com/JeoJay127/OCLP-X/tree/main/payloads/Kexts/Wifi). Keep the kext load order:

![Atheros kexts](images/monterey-atheros-kexts.png)

Example: Qualcomm Atheros AR9380 on Sequoia 15:

![Sequoia AR9380](images/sequoia-ar9380.png)
