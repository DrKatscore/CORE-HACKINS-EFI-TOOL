import 'package:rapidefi/utils/config/models/kernel/kext_group.dart';
import 'package:rapidefi/utils/config/presets/sections/config_kernel.dart';

class ConfigKextGroups {
  ConfigKextGroups._();

  static final cpuFriend = KextGroup(
    id: 'cpu_friend',
    title: 'CPU frequency scaling drivers; primarily provides MacPro7,1 frequency-scaling support for 11th–14th generation CPUs',
    description: '',
    kexts: [
      ConfigKernel.CPUFriend,
      ConfigKernel.CPUFriendDataProvider,
    ],
  );

  static final realtekCardReader = KextGroup(
    id: 'realtek_card_reader',
    title: 'RealtekCardReader',
    description: 'Realtek SD card readers and their drivers',
    kexts: [
      ConfigKernel.RealtekCardReader,
      ConfigKernel.RealtekCardReaderFriend,
    ],
  );

  static final appleIntelCpuPowerManagement = KextGroup(
    id: 'apple_intel_cpu_power_management',
    title: 'Fix CPU power management on Intel 3rd-generation and older platforms running Ventura 13 and later',
    description: '',
    kexts: [
      ConfigKernel.AppleIntelCPUPowerManagement,
      ConfigKernel.AppleIntelCPUPowerManagementClient,
    ],
  );

  static final applePs2SmartTouchPad = KextGroup(
    id: 'apple_ps2_smart_touchpad',
    title: 'ApplePS2SmartTouchPad',
    description:
        '适用于3代及以下老平台,基于PS/2总线协议连接的输入设备,如键盘、鼠标、触摸板等.能实现一定程度的多点触控功能，但支持有限。',
    kexts: [
      ConfigKernel.ApplePS2SmartTouchPad,
      ConfigKernel.ApplePS2SmartTouchPadApplePS2Controller,
      ConfigKernel.ApplePS2SmartTouchPadApplePS2Keyboard,
    ],
  );

  static final voodooPs2Controller = KextGroup(
    id: 'voodoo_ps2_controller',
    title: 'VoodooPS2Controller',
    description:
        '适用于3代及以上平台,基于PS/2总线协议连接的输入设备,如键盘、鼠标、触摸板等.通过子驱动提供对 PS/2 触摸板的支持，并且能实现一定程度的多点触控功能，但支持有限。',
    kexts: [
      ConfigKernel.VoodooPS2Controller,
      ConfigKernel.VoodooPS2ControllerVoodooInput,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Keyboard,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Mouse,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Trackpad,
    ],
  );

  static final voodooPs2ControllerWithI2c = KextGroup(
    id: 'voodoo_ps2_controller_with_i2c',
    title: 'VoodooPS2Controller + VoodooI2C',
    description:
        'PS2键盘,适用于基于I2C总线协议连接的触摸板、触摸屏、传感器和其他输入设备。提供多点触控手势支持，模拟 macOS 原生的触控体验。',
    kexts: [
      ConfigKernel.VoodooPS2Controller,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Keyboard,
      ConfigKernel.VoodooI2C,
      ConfigKernel.VoodooI2CVoodooInput,
      ConfigKernel.VoodooI2CVoodooI2CServices,
      ConfigKernel.VoodooI2CVoodooGPIO,
      ConfigKernel.VoodooI2CHID,
    ],
  );

  static final voodooPs2ControllerWithRmi = KextGroup(
    id: 'voodoo_ps2_controller_with_rmi',
    title: 'VoodooPS2Controller + VoodooRMI',
    description:
        'PS2键盘,适用于基于RMI4协议总线协议连接的Synaptics触摸板。专注于更好地支持 Synaptics 设备，提供类似 macOS 原生触摸板的多点触控和手势功能。',
    kexts: [
      ConfigKernel.VoodooPS2Controller,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Keyboard,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Mouse,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Trackpad,
      ConfigKernel.VoodooRMI,
      ConfigKernel.VoodooRMIVoodooInput,
      ConfigKernel.VoodooSMBus,
      ConfigKernel.VoodooRMIRMISMBus,
    ],
  );

  static final voodooPs2ControllerWithRmiI2c = KextGroup(
    id: 'voodoo_ps2_controller_with_rmi_i2c',
    title: 'VoodooPS2Controller + VoodooRMII2C + VoodooI2C',
    description:
        'PS2键盘,适用于基于I2C总线的触摸设备和使用RMI4协议的Synaptics触摸板。RMII2C结合 VoodooI2C 和 VoodooRMI 的优势。',
    kexts: [
      ConfigKernel.VoodooPS2Controller,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Keyboard,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Mouse,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Trackpad,
      ConfigKernel.VoodooRMI,
      ConfigKernel.VoodooRMIVoodooInput,
      ConfigKernel.VoodooI2C,
      ConfigKernel.VoodooRMIRMII2C,
    ],
  );

  static final voodooPS2KeyboardAndMouse = KextGroup(
    id: 'voodoo_ps2_keyboard_and_mouse',
    title: 'VoodooPS2KeyboardAndMouse',
    description: 'Drivers for PS/2-connected keyboards and mice',
    kexts: [
      ConfigKernel.VoodooPS2Controller,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Keyboard,
      ConfigKernel.VoodooPS2ControllerVoodooPS2Mouse,
    ],
  );

  static final bigSurface = KextGroup(
    id: 'big_surface',
    title: 'BigSurface',
    description: 'Driver bundle for Microsoft Surface keyboards, touchpads and touchscreens.',
    kexts: [
      ConfigKernel.BigSurfaceVoodooGPIO,
      ConfigKernel.BigSurfaceVoodooSerial,
      ConfigKernel.BigSurfaceVoodooInput,
      ConfigKernel.BigSurface,
      ConfigKernel.BigSurfaceHIDDriver,
    ],
  );

  static final brcm94360 = KextGroup(
    id: 'brcm94360',
    title: 'Broadcom BCM94360 native-support series',
    description:
        'Apple AirPort和Fenvi免驱卡,Ventura及以下免驱,补丁支持Sonoma 14及Sequoia 15! 注意:Sonoma 14及以上系统需要使用OCLP打补丁方可正常使用！！！',
    kexts: [
      ConfigKernel.IOSkywalkFamily,
      ConfigKernel.IO80211FamilyLegacy,
      ConfigKernel.IO80211FamilyLegacyAirPortBrcmNIC,
    ],
  );

  static final brcm943xx = KextGroup(
    id: 'brcm943xx',
    title: 'Broadcom BCM943XX series requiring additional drivers',
    description:
        'Apple AirPort和Fenvi以外的卡,Catalina及以下免驱,补丁支持Sonoma 14及Sequoia 15! 注意:Sonoma 14及以上系统需要使用OCLP打补丁方可正常使用！！！',
    kexts: [
      ConfigKernel.IOSkywalkFamily,
      ConfigKernel.IO80211FamilyLegacy,
      ConfigKernel.IO80211FamilyLegacyAirPortBrcmNIC,
      ConfigKernel.AirportBrcmFixup,
      ConfigKernel.AirportBrcmFixupAirPortBrcm4360_Injector,
      ConfigKernel.AirportBrcmFixupAirPortBrcmNIC_Injector,
    ],
  );

  static final brcm4331 = KextGroup(
    id: 'brcm4331',
    title: 'Legacy Broadcom BCM4331',
    description: 'Note: macOS Monterey 12 and later require OCLP patches to work correctly.',
    kexts: [
      ConfigKernel.corecaptureElCap,
      ConfigKernel.IO80211ElCap,
      ConfigKernel.IO80211ElCap_AirPortBrcm4331,
    ],
  );

  static final brcm43224 = KextGroup(
    id: 'brcm43224',
    title: 'Legacy Broadcom BCM43224',
    description: 'Note: macOS Monterey 12 and later require OCLP patches to work correctly.',
    kexts: [
      ConfigKernel.corecaptureElCap,
      ConfigKernel.IO80211ElCap,
      ConfigKernel.IO80211ElCap_AppleAirPortBrcm43224,
    ],
  );

  static final atherosWifiModels = KextGroup(
    id: 'atheros_wifi_models',
    title: 'Qualcomm (Atheros) Wi-Fi model drivers',
    description: 'Manual Qualcomm Wi-Fi selection',
    kexts: [
      ConfigKernel.AirPortAtheros40_9285,
      ConfigKernel.AirPortAtheros40_9380,
      ConfigKernel.AirPortAtheros40_9485,
      ConfigKernel.AirPortAtheros40_9565,
      ConfigKernel.AirPortAtheros40_9462,
      ConfigKernel.AirPortAtheros40_9463,
    ],
  );

  static final atherosWifiLegacySupport = KextGroup(
    id: 'atheros_wifi_legacy_support',
    title: 'Qualcomm (Atheros) Wi-Fi dependencies for Big Sur and earlier',
    description: 'On macOS Big Sur 11 and earlier, use HS80211Family with the driver for your specific model',
    kexts: [
      ConfigKernel.HS80211Family,
    ],
  );

  static final atherosWifiModernSupport = KextGroup(
    id: 'atheros_wifi_modern_support',
    title: 'Qualcomm (Atheros) Wi-Fi dependencies for Monterey and later',
    description: 'On macOS Monterey 12 and later, use the IO80211ElCap combination',
    kexts: [
      ConfigKernel.corecaptureElCap,
      ConfigKernel.IO80211ElCap,
      ConfigKernel.IO80211ElCap_AirPortAtheros40,
    ],
  );

  static final optionalGroups = [
    cpuFriend,
    realtekCardReader,
    appleIntelCpuPowerManagement,
  ];

  static final touchPadGroups = [
    applePs2SmartTouchPad,
    voodooPs2Controller,
    voodooPs2ControllerWithI2c,
    voodooPs2ControllerWithRmi,
    voodooPs2ControllerWithRmiI2c,
    bigSurface,
  ];

  static final brcmWifiGroups = [
    brcm94360,
    brcm943xx,
    brcm4331,
    brcm43224,
  ];

  static final atherosWifiGroups = [
    atherosWifiModels,
    atherosWifiLegacySupport,
    atherosWifiModernSupport,
  ];

  static final requiredTogetherGroups = [
    ...optionalGroups,
    ...touchPadGroups,
    ...brcmWifiGroups,
    atherosWifiLegacySupport,
    atherosWifiModernSupport,
  ];
}
