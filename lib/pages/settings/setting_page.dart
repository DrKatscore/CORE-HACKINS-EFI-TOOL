import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rapidefi/extension/bool_extension.dart';
import 'package:rapidefi/extension/color_extension.dart';
import 'package:rapidefi/pages/update_check.dart';
import 'package:rapidefi/pages/settings/out_efi_options.dart';
import 'package:rapidefi/pages/shared/widgets/choice_list.dart';
import 'package:rapidefi/pages/shared/widgets/settings_choice_card.dart';
import 'package:rapidefi/pages/shared/widgets/title_card.dart';
import 'package:rapidefi/utils/app_info.dart';
import 'package:rapidefi/utils/constant.dart';
import 'package:rapidefi/utils/theme.dart';
import 'package:rapidefi/pages/settings/theme_widget.dart';
import 'package:rapidefi/widgets/inkwell_widget.dart';
import 'package:sp_util/sp_util.dart';

const String snippet = '''
1.By default, the tool enables “Add an OpenCore boot theme when configuring EFI”. When generating an EFI, the tool adds an OpenCore boot theme.Uncheck this option if you do not want the theme.

2.By default, the tool enables “Generate a configModel file in the EFI folder”. When generating an EFI, the tool creates a configModel file in the output folder.This file can be used to edit the EFI again. See the “Build EFI” section for details.

3.If “Compress EFI to ZIP” is enabled, the tool also creates a ZIP archive of the generated EFI.ZIP compression affects the overall export time, especially on slower hardware. Enable it only when needed.
''';

const String copyRights = '''
Copyright (C) 2024 JeoJay

License

Use is permitted under the following conditions:

1.Non-commercial use:
This software is free and open source for non-commercial use. Selling this software is prohibited.

2.Attribution:
Any redistribution, quotation, or use on a third-party website must clearly identify the source and include the following information:

This software was developed by JeoJay. Copyright (C) 2024 JeoJay. Copyright © 2024 com.jeojay. All rights reserved.

3.Copyright notice:
Do not modify or remove the original copyright notice or attribution when redistributing or using any part of this software.

Disclaimer:
This software is provided “as is”, without warranties of any kind. The copyright holder is not liable for direct or indirect damages arising from its use.

 ''';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  late final appTheme = context.watch<AppTheme>();
  bool _checkingUpdate = false;
  List<OutEfiOptions> EFIOptionsList = [
    OutEfiOptions(
        key: Constant.configOpenCoreTheme,
        enabled: SpUtil.getBool(Constant.configOpenCoreTheme, defValue: true)
            .nullSafe,
        name: 'Add OpenCore boot theme when configuring EFI'),
    OutEfiOptions(
        key: Constant.outConfigModel,
        enabled:
            SpUtil.getBool(Constant.outConfigModel, defValue: true).nullSafe,
        name: 'Generate configModel file in EFI folder'),
    OutEfiOptions(
        key: Constant.zipEFI,
        enabled: SpUtil.getBool(Constant.zipEFI, defValue: false).nullSafe,
        name: 'Compress EFI to ZIP'),
  ];

  List<Widget> get children {
    return [
      const TitleCard(
        title: 'Copyright Notice',
        snippet: copyRights,
      ),
      SettingsChoiceCard<String>(
          title: 'Dark Mode:',
          choices: themeModeCHMap.values.toList(),
          selectedChoices: [themeModeCHMap[appTheme.themeMode.name] ?? ''],
          onChanged: (List<String> value) {
            String? selectedValue = value.firstOrNull;
            var key = themeModeCHMap.keys.firstWhere(
              (type) => themeModeCHMap[type] == selectedValue,
              orElse: () => appTheme.themeMode.name,
            );
            appTheme.mode = themeModeMap[key]!;
          }),
      TitleCard(
          title: 'Theme Color:',
          content: Row(
            children: [
              const SizedBox(
                width: 15,
              ),
              InkWellWidget(
                height: 30,
                width: 30,
                radius: 6,
                backgroundColor: appTheme.theme,
              ),
            ],
          ),
          expander: ThemeWidget(
              onTap: (primaryColor) {
                appTheme.primaryColor = primaryColor;
              },
              hasExpaner: false,
              primary: appTheme.theme,
              defaultPrimary: Colors.red,
              defaultCustomPrimary:
                  Theme.of(context).colorScheme.primary.toMaterialColor())),
      TitleCard(
        title: 'App Font:',
        content: Row(
          children: [
            const SizedBox(
              width: 15,
            ),
            Text(appFontFamilyMap[appTheme.appFontFamily]!),
          ],
        ),
        expander: ChoiceList(
          isMultipleSelection: false,
          allowToggle: false,
          onChanged: (value) {
            if (value.isNotEmpty) {
              final matchingKeys = appFontFamilyMap.entries
                  .where((entry) => entry.value == value.first)
                  .map((entry) => entry.key)
                  .toList();
              if (matchingKeys.isNotEmpty) {
                appTheme.appFontFamily = matchingKeys.first;
              }
            }
          },
          choices: appFontFamilyMap.values.toList(),
          selectedChoices: [appFontFamilyMap[appTheme.appFontFamily]!],
        ),
      ),
      SettingsChoiceCard<String>(
        title: 'General EFI Settings:',
        choices: EFIOptionsList.map((e) => e.name).toList(),
        selectedChoices:
            EFIOptionsList.where((e) => e.enabled).map((e) => e.name).toList(),
        isMultipleSelection: true,
        allowToggle: false,
        onChanged: (List<String> value) {
          final valueSet = value.toSet();

          for (var op in EFIOptionsList) {
            op.enabled = valueSet.contains(op.name);
            SpUtil.putBool(op.key, op.enabled);
          }
        },
        snippet: snippet,
      ),
      TitleCard(
        title: 'App Updates:',
        content: _buildUpdateContent(),
      ),
    ];
  }

  Widget _buildUpdateContent() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FutureBuilder<String>(
          future: AppInfo.version,
          builder: (context, snapshot) {
            final version = snapshot.data ?? '--';
            return Text(
              'Current Version: $version',
              style: const TextStyle(fontSize: 13),
            );
          },
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 92,
          height: 30,
          child: ElevatedButton(
            onPressed: _checkingUpdate ? null : _checkUpdate,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              textStyle: const TextStyle(fontSize: 13),
            ),
            child: Text(_checkingUpdate ? 'Checking...' : 'Check for Updates'),
          ),
        ),
      ],
    );
  }

  Future<void> _checkUpdate() async {
    setState(() => _checkingUpdate = true);
    try {
      await UpdateDialog.checkLatestRelease(context, silent: false);
    } finally {
      if (mounted) setState(() => _checkingUpdate = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        itemCount: children.length,
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(height: 10);
        },
        itemBuilder: (BuildContext context, int index) {
          return children[index];
        },
      ),
    );
  }
}
