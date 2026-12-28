import 'package:rapidefi/utils/config/catalogs/bluetooth_nvram/bluetooth_nvram_option.dart';
import 'package:flutter/material.dart';
import 'package:rapidefi/utils/config/models/nvram/nvram_add.dart';
import 'package:rapidefi/pages/shared/widgets/choice_list.dart';
import 'package:rapidefi/pages/shared/widgets/scrollable_choice_list_panel.dart';

class BluetoothWidget extends StatefulWidget {
  final ValueChanged<String?>? onChanged;
  final NvramAdd? nvramAdd;
  final List<BluetoothNvramOption> nvramOptions;
  final BluetoothNvramOption? selectedNvramOption;

  const BluetoothWidget({
    super.key,
    this.onChanged,
    this.nvramAdd,
    this.nvramOptions = const [],
    this.selectedNvramOption,
  });

  @override
  State<BluetoothWidget> createState() => _BluetoothWidgetState();
}

class _BluetoothWidgetState extends State<BluetoothWidget> {
  String tip = r'''
  Bluetooth Driver Notes:
  1. When Intel Wi-Fi is selected, the matching Intel Bluetooth driver is added automatically based on the macOS version.
  2. When Broadcom Wi-Fi is selected, the matching Broadcom Bluetooth driver is added automatically based on the macOS version.
  3. When Atheros Wi-Fi is selected, the Atheros Bluetooth driver is added automatically.
  4. If no Wi-Fi model is selected, or your Bluetooth model is not covered above, select the driver manually.
  5. Bluetooth uses the USB bus. If it still does not work after adding drivers and patches, make sure your USB configuration is correct.
  ''';

  @override
  Widget build(BuildContext context) {
    final nvramOptions = widget.nvramOptions;
    final selectedNvramOption = widget.selectedNvramOption;
    return ScrollableChoiceListPanel(
      children: [
        Text(tip, style: TextStyle(fontSize: 13)),
        ChoiceList(
          subTitle: 'Bluetooth NVRAM Arguments:',
          choices: nvramOptions.map((option) => option.title).toList(),
          selectedChoices: [
            if (selectedNvramOption != null) selectedNvramOption.title
          ],
          allowToggle: true,
          onChanged: (value) {
            final title = value.firstOrNull;
            final option = nvramOptions
                .where((option) => option.title == title)
                .firstOrNull;
            widget.onChanged?.call(option?.id);
          },
        )
      ],
    );
  }
}
