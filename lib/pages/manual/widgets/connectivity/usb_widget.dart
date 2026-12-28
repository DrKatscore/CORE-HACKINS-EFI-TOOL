import 'package:rapidefi/pages/shared/formatters/kext_label.dart';
import 'package:rapidefi/utils/config/models/kernel/kernel_kext.dart';
import 'package:rapidefi/utils/config/models/uefi/uefi_quirks.dart';
import 'package:rapidefi/utils/config/presets/sections/config_kernel.dart';
import 'package:flutter/material.dart';
import 'package:rapidefi/utils/device_util.dart';
import 'package:rapidefi/widgets/choose_file.dart';

import 'package:rapidefi/pages/shared/widgets/choice_list.dart';
import 'package:rapidefi/pages/shared/widgets/kext_choice_list.dart';

class USBWidget extends StatefulWidget {
  final ValueChanged onChanged;
  final ValueChanged<bool>? onUEFIQuirksChanged;
  final ValueChanged? onUTBMapPathChanged;
  final KernelKext? usbDriverType;
  final UefiQuirks? uefiQuirks;
  final String? utbMapPath;
  static final choices = [ConfigKernel.USBInjectAll, ConfigKernel.USBToolBox];

  const USBWidget({
    super.key,
    required this.onChanged,
    this.onUEFIQuirksChanged,
    this.onUTBMapPathChanged,
    this.usbDriverType,
    this.uefiQuirks,
    this.utbMapPath,
  });

  @override
  State createState() => _USBWidgetState();
}

class _USBWidgetState extends State<USBWidget> {
  late KernelKext? usbDriverType = widget.usbDriverType;
  late UefiQuirks uefiQuirks = widget.uefiQuirks ?? UefiQuirks();
  late String? utbMapPath = widget.utbMapPath;

  Widget chooseUTBMap() {
    return ChooseFileWidget(
      buttonText: 'Select UTBMap',
      onValid: (filePath) async {
        return filePath.endsWith('UTBMap.kext');
      },
      onChanged: (filePath) {
        utbMapPath = filePath;
        widget.onUTBMapPathChanged?.call(filePath);
      },
      directoryPath: '',
      hintText: utbMapPath ?? 'Select the UTBMap.kext generated with USBToolBox',
      allowedExtensions: Device.isMacOS ? null : const ['kext'],
      openFile: Device.isMacOS ? true : !Device.isWindows,
    );
  }

  @override
  Widget build(BuildContext context) {
    final choices = USBWidget.choices;
    final bool owner = uefiQuirks.releaseUsbOwnership;
    const releaseUsbOwnershipText =
        "Enable the UEFI → Quirks → ReleaseUsbOwnership option to release USB controller ownership from firmware drivers. Most motherboards release USB ownership automatically (often through the XHCI/EHCI hand-off BIOS option), but some firmware does not, including certain H110, B150, B250 and Lenovo Q270 OEM boards. Symptoms may include macOS boot hangs caused by USB issues or USB keyboards and mice not working at startup. Use this quirk only when necessary.";
    return KextChoiceListCard(
      title: "USB Driver:",
      cardSubTitle: "(USBInjectAll is used by default)",
      choices: choices,
      selectedChoices: usbDriverType?.bundlePath.isNotEmpty == true
          ? [usbDriverType!]
          : [],
      isMultipleSelection: false,
      allowToggle: true,
      labelBuilder: kextDescriptionLabel,
      header: ChoiceList(
        choices: [releaseUsbOwnershipText],
        selectedChoices: [owner ? releaseUsbOwnershipText : ''],
        onChanged: (value) {
          widget.onUEFIQuirksChanged?.call(value.isNotEmpty);
        },
      ),
      footer: usbDriverType?.bundlePath == ConfigKernel.USBToolBox.bundlePath
          ? chooseUTBMap()
          : const SizedBox.shrink(),
      onChanged: (List<KernelKext> value) {
        usbDriverType = value.firstOrNull;
        widget.onChanged.call(usbDriverType);
        setState(() {});
      },
    );
  }
}
