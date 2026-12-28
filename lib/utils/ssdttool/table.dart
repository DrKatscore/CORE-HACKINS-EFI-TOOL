//  table.dart
//  Created by JeoJay127
//
extension MapExtension on Map<String, dynamic> {
  String get name => this['name'] ?? '';
}

class ACPITable {
  static const ssdtHPET = {
    'name': 'SSDT-HPET',
    'remark': 'Resolve IRQ conflicts; commonly used to fix audio issues',
    'note': '''
•	HPET (High Precision Event Timer) is a hardware component used for system timing.
•	On macOS, the HPET device on some motherboards can cause IRQ (interrupt request) conflicts, affecting audio devices and potentially making the system unstable or preventing it from booting.
•	This patch adjusts HPET-related ACPI device definitions to avoid IRQ conflicts, allowing macOS to use the HPET timer correctly, fixing audio issues and improving system stability.
   ''',
  };

  static const ssdtECUSBXDesktop = {
    'name': 'SSDT-EC-USBX-DESKTOP',
    'remark': 'Emulate the EC and inject USB power properties (for 6th-generation and newer Intel desktops)',
    'note': '''
•	For 6th-generation and newer Intel desktop systems
•	This patch disables the original EC device and creates a virtual EC device so macOS detects a compatible EC, resolving boot issues caused by a missing EC device.
•	Adds the required USB power properties to address potential issues. Equivalent to combining SSDT-EC-DESKTOP.aml and SSDT-USBX.aml.
        ''',
  };

  static const ssdtECUSBXLaptop = {
    'name': 'SSDT-EC-USBX-LAPTOP',
    'remark': 'Emulate an EC without modifying the existing EC, and inject USB power properties (for 6th-generation and newer Intel laptops)',
    'note': '''
•	For 6th-generation and newer Intel laptops
•	For laptops. It leaves the existing EC unchanged and creates a separate virtual EC to avoid disrupting the original device or laptop power management and keyboard backlight features.
•	Adds the required USB power properties to address potential issues. Equivalent to combining SSDT-EC-LAPTOP.aml and SSDT-USBX.aml.
''',
  };

  static const ssdtECDesktop = {
    'name': 'SSDT-EC-DESKTOP',
    'remark': 'Emulate an EC (for 5th-generation and older Intel desktops)',
    'note': '''
•	For 5th-generation and older Intel desktop systems
•	This patch disables the original EC device and creates a virtual EC device so macOS detects a compatible EC, resolving boot issues caused by a missing EC device.
        ''',
  };

  static const ssdtECLaptop = {
    'name': 'SSDT-EC-LAPTOP',
    'remark': 'Emulate an EC without modifying the existing EC (for 5th-generation and older Intel laptops)',
    'note': '''
•	For 5th-generation and older Intel laptops
•	It leaves the existing EC unchanged and creates a separate virtual EC to avoid disrupting the original device or laptop power management and keyboard backlight features.
''',
  };

  static const ssdtUSBX = {
    'name': 'SSDT-USBX',
    'remark': 'USB power property fix (for 6th-generation and newer Intel platforms)',
    'note': '''
•	For Intel Skylake 6th-generation and newer, Haswell-E 4th-generation and newer server platforms, and AMD Ryzen systems.
•	Starting with Intel Skylake and newer processors, macOS requires specific USB power properties so USB devices receive power and are detected correctly.
•	This patch adjusts USB port power management to meet macOS requirements and addresses device detection, insufficient power and hot-plugging issues.
•	For laptops: combining SSDT-EC-LAPTOP.aml and SSDT-USBX.aml is equivalent to SSDT-EC-USBX-LAPTOP.aml.
•	For desktops: combining SSDT-EC-DESKTOP.aml and SSDT-USBX.aml is equivalent to SSDT-EC-USBX-DESKTOP.aml.
''',
  };

  static const ssdtPLUG = {
    'name': 'SSDT-PLUG',
    'remark': 'CPU core identification, frequency scaling and power management fixes',
    'note': '''
•	SSDT-PLUG is for Intel Haswell 4th–11th generation and Haswell-E 4th-generation and newer server platforms. The tool detects and generates it automatically when customizing SSDT-PLUG.
•	SSDT-PLUG-ALT is for Intel Alder Lake 12th-generation and newer and AMD Ryzen platforms. The tool detects and generates it automatically under the name SSDT-PLUG-ALT.
•	macOS relies on the CPU power-management plugin (PluginType) to adjust CPU frequency and improve efficiency and battery life.
•	This patch modifies the CPU definition so macOS recognizes it as a processor requiring plugin-type = 1, allowing CPU frequency management to load correctly and improving performance and power control.
          ''',
  };

  static const ssdtPMC = {
    'name': 'SSDT-PMC',
    'remark': 'Enable NVRAM support (usually for native Intel 300-series motherboards)',
    'note': '''
•	For Intel Coffee Lake 8th- through 9th-generation platforms
•	Native 300-series motherboards (such as Z370 and B360) may not use NVRAM correctly in macOS, preventing settings such as iMessage, volume preferences and boot arguments from being saved.
•	This patch enables the motherboard's PMC (Power Management Controller), allowing macOS to use native NVRAM without the additional EmuVariableUEFI driver.
''',
  };

  static const ssdtPNLF = {
    'name': 'SSDT-PNLF',
    'remark': 'Add a PNLF device for backlight support (laptops and all-in-one systems only)',
    'note': '''
•	macOS requires a PNLF (Panel Brightness) device to control laptop display brightness correctly.
•	This patch creates a PNLF device in ACPI so macOS can adjust display brightness and show the brightness control in System Settings.
•	For laptops and some all-in-one systems; fixes unavailable brightness controls.
•	UID = 14: Intel 1st-generation Arrandale, 2nd-generation Sandy Bridge and 3rd-generation Ivy Bridge.
  Note: Some systems may have limited maximum brightness or other issues with UID 14. Set the correct integrated GPU device path; additional IGPU register information may also be required.
•	UID = 15: Intel 4th-generation Haswell and 5th-generation Broadwell.
•	UID = 16: Intel 6th-generation Skylake, 7th-generation Kaby Lake and some 4th-generation Haswell systems.
•	UID = 17: Custom brightness settings, usually for non-standard devices or special Hackintosh configurations.
•	UID = 18: Custom brightness settings, usually for non-standard devices or special Hackintosh configurations.
•	UID = 19: Intel 8th-generation Coffee Lake through 10th-generation systems, and AMD laptops.
•	UID = 99: Other (requires custom applbkl-name / applbkl-data device properties); may not work correctly.
''',
  };

  static const ssdtBAT = {
    'name': 'SSDT-BAT',
    'remark': 'Battery hotpatch (fixes missing battery status and related issues)',
    'note': '''
• Automatically finds the battery device (PNP0C0A) and embedded controller (PNP0C09), then analyzes dependencies between battery methods.
• Automatically fixes EC field reads and writes wider than 8 bits and generates the required field, method and Mutex rename patches.
• Generates SSDT-BAT for a single battery, or SSDT-BATC for multiple batteries, combining battery status and capacity information.
• If B1B2/B1B4 methods are detected, a similar battery patch may already be present in ACPI. Re-extract the original ACPI tables before continuing.
''',
  };

  static const ssdtALS0 = {
    'name': 'SSDT-ALS0',
    'remark': 'Provide sensor support for display brightness control (laptops and all-in-one systems only)',
    'note': '''
•	Simulates and enables Apple's native Ambient Light Sensor (ALS) to support automatic display brightness adjustment.
•	If your device has an ALS (as on some high-end laptops) and it is not working correctly, try adding SSDT-ALS0. Otherwise, this patch is not recommended.
•	Applies only to all-in-one (AIO) systems and laptops.
          ''',
  };

  static const ssdtXOSI = {
    'name': 'SSDT-XOSI',
    'remark': 'Make macOS identify as Windows to unlock devices that may otherwise be hidden (such as I2C touchpads)',
    'note': '''
•	_OSI (Operating System Interface) is an ACPI method that allows an operating system to report which features it supports.
•	Some motherboard firmware enables devices based on the _OSI return value. If macOS is not recognized, certain features may remain unavailable.
•	This patch makes firmware identify macOS as Windows, activating hidden features such as I2C touchpads and battery management.
          ''',
  };

  static const ssdtRHUB = {
    'name': 'SSDT-RHUB',
    'remark': 'USB port reset and correction',
    'note': '''
•	Some OEM firmware does not follow ACPI specifications, which can cause macOS startup issues. This patch disables the RHUB device and forces macOS to rebuild the ports.
•	This patch resets the USB controller during macOS startup, including disabling and renaming USB devices such as EHC1 and EHC2. It helps macOS detect USB ports correctly and works with USB maps such as UTBMap.kext.
• Usually for 400-series desktop motherboards (such as ASUS) and mobile Ice Lake platforms (such as Dell and Lenovo).
''',
  };

  static const ssdtBridge = {
    'name': 'SSDT-Bridge',
    'remark': 'Create bridges for missing PCI device paths',
    'note': '''
•	Some motherboard or device PCI paths may not be recognized correctly by macOS, preventing devices such as graphics cards, audio devices and Wi-Fi adapters from working.
•	This patch creates the correct PCI bridges so macOS can recognize and use these devices.
''',
  };

  static const ssdtAPIC = {
    'name': 'SSDT-APIC',
    'remark': 'Correct the APIC table to fix CPU kernel panics (for HEDT/server platforms)',
    'note': '''
•	Fixes or rewrites Processor IDs in the APIC table so macOS recognizes the CPU core count and numbering correctly, avoiding kernel panics or core-detection errors.
•	The original APIC table must be dropped in firmware settings before the patched table can load.
•	For Intel HEDT/server platforms such as X58, X79, X99 and X299.
''',
  };

  static const ssdtDMAR = {
    'name': 'SSDT-DMAR',
    'remark': 'Remove reserved DMAR memory regions to fix boot and network adapter compatibility issues',
    'note': '''
•	DMAR (DMA Remapping Table) is part of Intel VT-d virtualization technology and provides IOMMU (Input-Output Memory Management Unit) support.
•	This patch removes problematic reserved memory regions from the DMAR table to prevent macOS from misreading DMAR data and failing to boot.
•	Improves VT-d compatibility on macOS Big Sur and later, especially for hardware using DriverKit drivers.
•	macOS supports VT-d, but some motherboard or BIOS DMAR tables have compatibility issues that may cause kernel panics, boot hangs or instability while parsing ACPI DMAR (often around AppleACPICPU, IOPCI or AppleVTD log messages).
•	Supported hardware includes I225 and Aquantia network adapters and some Wi-Fi devices.
•	The original DMAR table must be dropped in firmware settings before the patched table can load.
•	Compatible CPUs: any processor that supports VT-d.
''',
  };

  static const ssdtSBUSMCHC = {
    'name': 'SSDT-SBUS-MCHC',
    'remark': 'Add system bus (SMBus) support',
    'note': '''
•	macOS requires an SMBus (System Management Bus) device for certain services, such as:
  I2C touchpads, battery management, ambient-light brightness control, and some Wi-Fi/Bluetooth devices.
•	SSDT-SBUS-MCHC adds SBUS (System Management Bus) and MCHC (Memory Controller) devices to ACPI so macOS recognizes a compatible Apple-style device and related features work correctly.
•	Try this patch if the I2C touchpad, battery information or automatic brightness control is not working.
''',
  };

  static const ssdtIMEI = {
    'name': 'SSDT-IMEI',
    'remark': 'Fix integrated graphics acceleration issues (usually for Ivy Bridge and Sandy Bridge)',
    'note': '''
•	Intel Management Engine Interface (MEI/IMEI/HECI) is a hardware interface for the management engine. This patch is needed only on older Sandy/Ivy Bridge platforms or motherboards missing the device.
•	For 3rd-generation Intel Ivy Bridge CPUs paired with 6-series motherboards (for example, an i3-3225 with H61) when integrated graphics acceleration fails.
•	For 2nd-generation Intel Sandy Bridge CPUs paired with 7-series motherboards (for example, an i5-2500K with B75) when integrated graphics acceleration fails.
•	This SSDT is not needed for 3rd-generation Ivy Bridge CPUs with 7-series motherboards or 2nd-generation Sandy Bridge CPUs with 6-series motherboards.
• 4th-generation Intel Haswell and newer platforms usually provide MEI/IMEI/HECI correctly and do not need this SSDT.
          ''',
  };

  static const ssdtFixShutdown = {
    'name': 'SSDT-FixShutdown',
    'remark': 'Fix shutdown turning into restart or the system remaining powered on',
    'note': '''
•	Fixes shutdown issues on some motherboards where macOS does not fully power off the USB controller in S5, causing a restart or leaving the system powered on.
•	Requires the ACPI rename patch: _PTS -> ZPTS.
''',
  };

  static const checkSystemState = {
    'name': 'Check-System-State',
    'remark': 'Check the current system state, mainly to determine S3 sleep support (diagnostic only; does not generate an SSDT)',
    'note': '''
•	Checks whether the current machine uses AOAC (diagnostic only; does not generate an SSDT).
•	Checks the current BIOS system state, mainly to determine whether S3 sleep is supported (diagnostic only; does not generate an SSDT).
•	Note: S3 sleep is supported only on non-AOAC systems. AOAC systems conflict with S3 sleep and do not support it.
•	If a non-AOAC system reports that S3 sleep is unsupported, one of the following may apply (AOAC systems do not support S3 sleep):
  1. The motherboard firmware supports S3 sleep, but it is disabled in BIOS. Enable it in BIOS.
  2. The firmware supports S3, but the DSDT does not define the _S3 method. Adding the _S3 method may fix sleep.
  3. The firmware has removed S3 support entirely. Adding the _S3 method cannot restore it.
''',
  };

  static const checkAOAC = {
    'name': 'Check-AOAC',
    'remark': 'Check whether the current machine uses AOAC (diagnostic only; does not generate an SSDT)',
    'note': '''
•	Checks whether the current machine uses AOAC by examining FACP.aml (diagnostic only; does not generate an SSDT).
•	Note: S3 sleep is supported only on non-AOAC systems. AOAC systems, commonly found in laptops, do not support S3 sleep.
•	If an AOAC system enters S3 sleep, it may fail to wake and appear frozen, requiring a forced shutdown. Disabling S3 sleep is recommended.
•	For AOAC systems, consider these options:
  1. Unlock the BIOS and disable AOAC (usually difficult, but the most stable solution).
  2. Disable S3 sleep in BIOS or use SSDT-S3-DISABLE.
  3. Turn off power to the discrete GPU.
  4. Use NVMeFix.kext to enable APST for the SSD.
  5. Enable ASPM in BIOS Advanced settings and enable L1 with an SSDT patch.
''',
  };

  static const ssdtGPRW = {
    'name': 'SSDT-GPRW',
    'remark': 'Fix immediate wake caused by the USB controller',
    'note': '''
•	Rename GPRW to XPRW to fix immediate wake. Note: a USB keyboard may no longer wake the device; use the power button instead.
•	SSDT-GPRW is more common because most platforms use the GPRW method; only a few use UPRW.
•	For Skylake and newer platforms.
''',
  };

  static const ssdtUPRW = {
    'name': 'SSDT-UPRW',
    'remark': 'Fix immediate wake caused by the USB controller',
    'note': '''
•	Rename GPRW to XPRW to fix immediate wake. Note: a USB keyboard may no longer wake the device; use the power button instead.
•	SSDT-UPRW is rarely needed because most platforms use GPRW; only a few use UPRW.
•	For Skylake and newer platforms.
''',
  };
  static const ssdtLID = {
    'name': 'SSDT-LID',
    'remark': 'Fix sleep-button issues (for laptops)',
    'note': '''
•	On some computers, pressing the SLPB (PNP0C0E) sleep button passes incorrect ACPI arguments, causing macOS to interpret sleep as shutdown. This may cause an immediate restart, a crash after sleep, or corrupted system state.
•	When the sleep button is pressed, emulate a closed lid and convert the unsafe PNP0C0E sleep event to the safer PNP0C0D lid-close event.
•	Usually for laptops.
''',
  };

  static const ssdtWakeScreen = {
    'name': 'SSDT-WakeScreen',
    'remark': 'Fix displays that require a key press to turn on after waking',
    'note': '''
•	Fixes an issue where some systems require a key press to turn on the display after waking.
''',
  };

  static const ssdtLED = {
    'name': 'SSDT-LED',
    'remark': 'Fix abnormal power-button breathing-light behavior after wake (for Lenovo laptops)',
    'note': '''
•	Fixes lid and power-button breathing lights that do not return to normal after waking on some Lenovo laptops.
•	Fixes abnormal F4 microphone indicator behavior after waking on some Lenovo laptops.
•	Primarily for Lenovo laptops; usually not applicable to other brands.
''',
  };

  static const ssdtS3Disable = {
    'name': 'SSDT-S3-DISABLE',
    'remark': 'Disable system S3 sleep (fixes crashes, restarts or shutdown issues when waking from S3)',
    'note': '''
•	Disables S3 sleep only in macOS to prevent crashes, restarts or shutdowns when waking.
•	After disabling it, macOS no longer supports S3 sleep. The display may turn off, but the computer and fans continue running.
•	After disabling S3 sleep in macOS, you do not need to change other macOS settings or disable power saving. Previously, you may have needed to set System Settings → Turn display off when inactive → Never.
•	Use this when sleep issues persist and macOS power settings allow the display to turn off after 10 minutes. Waking from sleep may cause a crash, restart or shutdown. Disabling S3 sleep can fix this.
•	Requires the ACPI rename patch: _S3 -> XS3.
''',
  };

  static const ssdtFACP = {
    'name': 'SSDT-FACP',
    'remark': 'Change warm reboot to cold reboot to fix some hardware becoming unavailable',
    'note': '''
•	Changes warm reboot to cold reboot to fix hardware that becomes unavailable when restarting from Windows into macOS (for example, audio, Wi-Fi or Bluetooth).
•	Note: SSDT-FACP.aml is not generated. Only an ACPI patch is created. 
''',
  };

  static const ssdtGPUSPOOF = {
    'name': 'SSDT-GPU-SPOOF',
    'remark': 'GPU device ID mapping',
    'note': '''
• For AMD GPU device ID mapping. Injects a compatible device ID through ACPI so the system can load the corresponding graphics driver.
• Use only for models explicitly marked as requiring device ID mapping in RapidEFI compatibility data.
''',
  };

  static const ssdtPCIDISABLE = {
    'name': 'SSDT-PCI-DISABLE',
    'remark': 'ACPI device blocking',
    'note': '''
• Handles PCI devices at the ACPI level when they should not be exposed to macOS drivers, such as incompatible graphics cards, NVMe controllers or other expansion devices.
• On laptops, try power-level disabling first. If the firmware has no matching power method, fall back to driver-level avoidance.
• Desktops, NUCs and HEDT systems use a general avoidance method by default, avoiding reliance on discrete-GPU power methods that are often absent from firmware.
• All methods require a valid ACPI path. Devices without an ACPI path in the hardware report are skipped automatically.
''',
  };
  static const ssdtRMNE = {
    'name': 'SSDT-RMNE',
    'remark': 'Emulate a wired network adapter (for laptops without Ethernet)',
    'note': '''
•	Provides a NullEthernet virtual adapter for Hackintosh systems to satisfy Apple services such as iMessage, FaceTime and iCloud that expect a built-in network device.
  ''',
  };

  static const ssdtGPI0 = {
    'name': 'SSDT-GPI0',
    'remark': 'Fix laptop I2C touchpad issues (for laptops)',
    'note': '''
•	Fixes ACPI device-node attachment so macOS can enable the device and recognize certain I2C touchpads.
•	SSDT-GPI0 helps drivers attach to hardware devices. SSDT-XOSI mainly fixes incompatibilities between BIOS/ACPI initialization and OS detection; it may also fix some touchpad issues.

''',
  };

  static const ssdtCPUR = {
    'name': 'SSDT-CPUR',
    'remark': 'CPU renaming for B850, B650, B550 and A520 chipsets (Ryzen platforms only)',
    'note': '''
•	Renames the CPU on B850, B650, B550 and A520 chipsets to fix crashes caused by AMD platforms failing to identify the CPU. Recommended only when generating a preset SSDT patch.
•	When customizing SSDT patches, use the customized SSDT-PLUG. On AMD Ryzen platforms, it is automatically renamed to SSDT-PLUG-ALT.
''',
  };

  static const ssdtPLUGALT = {
    'name': 'SSDT-PLUG-ALT',
    'remark': 'Fix power management (for Intel 12th-generation and newer and some AMD Ryzen platforms)',
    'note': '''
•	macOS relies on the CPU power-management plugin (PluginType) to adjust CPU frequency and improve efficiency and battery life.
•	This patch modifies the CPU definition so macOS recognizes it as a processor requiring plugin-type = 1, allowing CPU frequency management to load correctly and improving performance and power control.
•	For Intel Alder Lake 12th-generation and newer and some AMD Ryzen platforms.
''',
  };

  static const ssdtAWAC = {
    'name': 'SSDT-AWAC',
    'remark': 'Disable AWAC (modern timer) (for Intel Coffee Lake 8th-generation and newer)',
    'note': '''
•	Disables AWAC (the modern timer) and enables or emulates the legacy RTC.
•	For Intel Coffee Lake 8th-generation and newer.
''',
  };

  static const ssdtUNC = {
    'name': 'SSDT-UNC',
    'remark': 'Required by all native X99 (C612) motherboards and most native X79 (C602) motherboards',
    'note': '''
•	This SSDT is for all X99 and most X79 motherboards. It disables unused ACPI devices to prevent IOPCIFamily-related kernel panics.
•	Motherboards: all native X99 (C612) and most native X79 (C602) boards.
''',
  };

  static const ssdtRTC0RANGE = {
    'name': 'SSDT-RTC0-RANGE',
    'remark': 'Enable or emulate the legacy RTC timer and fix the RTC range (for all native X99/C612 and X299 motherboards)',
    'note': '''
•	Enables or emulates the legacy RTC timer and fixes the RTC range.
• Fixes incorrect system time, RTC-related errors and sleep/wake issues.
•	This SSDT is for all X99 (C612) and X299 motherboards.
''',
  };

  static const ssdtDTGP = {
    'name': 'SSDT-DTGP',
    'remark': 'Add DTGP support',
    'note': '''
•	Injects hardware device properties to fix ACPI issues with some graphics cards, audio devices and Thunderbolt cards. Property injection may fail or have no effect if the DTGP method is unavailable.
''',
  };

  static const ssdtDMAC = {
    'name': 'SSDT-DMAC',
    'remark': 'Emulate a standard DMA controller',
    'note': '''
•	Creates a virtual standard DMA Controller (PNP0200) and completes the ACPI resource table so macOS can recognize LPC bus devices and DMA functionality.
•	Usually not needed on HEDT/server platforms.
•	Adds a missing component as an optional completeness improvement; not required.
''',
  };

  static const ssdtPWRB = {
    'name': 'SSDT-PWRB',
    'remark': 'Emulate a standard PWRB controller',
    'note': '''
•	Emulates a standard Power Button (PNP0C0C) device so macOS can recognize the system power button and support sleep and wake.
•	Some BIOS/motherboard ACPI trees lack PNP0C0C, preventing macOS from handling the power button correctly and potentially causing sleep/wake or menu power-button issues.
•	Adds a missing component as an optional completeness improvement; not required.
''',
  };

  static const ssdtSLPB = {
    'name': 'SSDT-SLPB',
    'remark': 'Emulate a standard SLPB controller',
    'note': '''
•	Emulates a standard Sleep Button (PNP0C0E) device so macOS can recognize the system sleep button and support sleep and wake.
•	Some BIOS/motherboard ACPI trees lack PNP0C0E, preventing macOS from handling the sleep button correctly and potentially causing sleep/wake or menu sleep-button issues.
•	This component is required when using the PNP0C0E sleep-fix method.
•	Adds a missing component as an optional completeness improvement; not required.
''',
  };

  static const ssdtMEM2 = {
    'name': 'SSDT-MEM2',
    'remark': 'Emulate the MEM2 device required by the integrated GPU',
    'note': '''
•	Adds the MEM2 ACPI device required by the integrated GPU and fixes related issues.
•	Completes integrated graphics memory mapping to prevent driver initialization failures.
•	For Haswell through Kaby Lake systems using integrated graphics only. Systems using only a discrete GPU usually do not need this SSDT.
''',
  };
}
