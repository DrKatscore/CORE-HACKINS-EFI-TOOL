import 'package:flutter/material.dart';
import 'package:rapidefi/utils/config/models/nvram/boot_arg_model.dart';
import 'package:rapidefi/utils/config/presets/sections/config_nvram.dart';
import 'package:rapidefi/pages/shared/widgets/boot_arg_choice_list.dart';
import 'package:rapidefi/pages/shared/widgets/scrollable_choice_list_panel.dart';

class NvidiaGPU extends StatefulWidget {
  const NvidiaGPU({
    super.key,
    this.selected = false,
    this.onChanged,
  });

  final bool selected;
  final ValueChanged<bool>? onChanged;

  @override
  State<NvidiaGPU> createState() => _NvidiaGPUState();
}

class _NvidiaGPUState extends State<NvidiaGPU> {
  final String tip = r'''
  The following NVIDIA GPU families are supported:
    •	Tesla family (8000–300 series): Native support up to macOS High Sierra 10.13.x (NVCAP correction may be required). Newer macOS versions require OCLP patches (no Metal support).
       Examples: 8600GT, 9600GT, GT210, GT220 and GT240. These GPUs are very old, may require NVCAP correction, and are not recommended.
    •	Kepler family (600–800 series): Native support up to macOS Big Sur 11.x. Newer versions require OCLP patches (Metal supported with native drivers).
       Kepler GPUs: GT630, GT635, GT640, GTX650, GTX660, GTX680, GT710, GT720, GT730, GT740, GTX760, GTX Titan Z, GTX Titan Black, and others.
       Kepler workstation GPUs: NVS 510, Quadro 410, Quadro K420, Quadro K600, Quadro K2000, and others.
    •	Fermi, Maxwell and Pascal families: Web Drivers support up to macOS High Sierra 10.13.x. macOS Big Sur 11.x and later require the boot arguments below and OCLP patches (no Metal support; non-native drivers). 
       Fermi GPUs: GT605, GT610, GT620, GT630, GT705, GT710, GT720, GT730, GT740, and others.
       Maxwell GPUs: GTX750, GTX750 Ti, GTX950, GTX960, GTX970, GTX980, and others. 
       Pascal GPUs: GTX1050, GTX1060, GTX1070, GTX1080, and others.
  The following NVIDIA GPU families are not supported (series 11 and later are unsupported):
    •	Series 16–50: GTX1650, GTX1660, RTX 2050, RTX 2060, RTX 3050, RTX 3060, RTX 4050, RTX 4060, RTX 5060, RTX 5070, and others.
  ''';

  @override
  Widget build(BuildContext context) {
    final bootArgOptions = <BootArgModel>[
      ConfigNvram.ngfxcompat_ngfxgl_nvda_drv_vrl,
    ];
    final selectedBootArgs = widget.selected
        ? bootArgOptions
        : const <BootArgModel>[];
    return ScrollableChoiceListPanel(
      child: BootArgChoiceList(
        options: bootArgOptions,
        selectedBootArgs: selectedBootArgs,
        header: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            tip,
            style: const TextStyle(fontSize: 12),
          ),
        ),
        isMultipleSelection: true,
        allowToggle: true,
        onChanged: (value) {
          widget.onChanged?.call(value.isNotEmpty);
        },
      ),
    );
  }
}
