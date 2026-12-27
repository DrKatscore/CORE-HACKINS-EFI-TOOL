import 'package:flutter/material.dart';
import 'package:rapidefi/utils/hardware/analysis/hardware_compatibility.dart';
import 'package:rapidefi/pages/hardware/models/hardware_models.dart';
import 'package:rapidefi/utils/hardware/analysis/hardware_utils.dart';
import 'package:rapidefi/pages/hardware/widgets/gpu_display_name.dart';
import 'package:rapidefi/pages/hardware/widgets/hardware_shared.dart';
import 'package:rapidefi/utils/hardware/analysis/gpu_compatibility_data.dart';

class GpuSection extends StatelessWidget {
  final Map<String, dynamic> rawInfo;
  final bool detailed;

  const GpuSection(this.rawInfo, {super.key, this.detailed = false});

  @override
  Widget build(BuildContext context) {
    final entries = hardwareDevices(rawInfo['GPU']).where((entry) {
      final gpu = safeMap(entry.value);
      return safeStr(gpu['Device ID']).isNotEmpty;
    }).toList();
    final connectedGpuNames = _connectedInternalGpuNames(rawInfo);
    final enforceInternalDisplay = _isLaptopPlatform(rawInfo) &&
        entries.length > 1 &&
        connectedGpuNames.isNotEmpty;
    final items = entries
        .map(
          (entry) => _GpuCompatibilityItem.from(
            rawInfo,
            entry,
            connectedGpuNames: connectedGpuNames,
            enforceInternalDisplay: enforceInternalDisplay,
          ),
        )
        .toList();
    final lines = entries.asMap().entries.map((indexedEntry) {
      final entry = indexedEntry.value;
      final item = items[indexedEntry.key];
      final gpu = safeMap(entry.value);
      final deviceId = safeStr(gpu['Device ID']);
      final record = GpuCompatibilityData.findSync(deviceId);
      final displayName =
          hardwareGpuDisplayName(entry.key, gpu, record: record);
      final targetDeviceId = record?.spoofDeviceIdPart ?? '';
      final color = item.note.level == CompatibilityLevel.supported
          ? null
          : item.note.color;
      return HardwareDeviceBlock([
        Wrap(
            spacing: 18,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SelectableText(
                joinNonEmpty([
                  displayName,
                  'Device ID: $deviceId',
                  'Codename: ${gpuCodename(gpu)}',
                  _gpuDeviceTypeLabel(gpu['Device Type']),
                ], '    '),
                style: TextStyle(fontSize: 14, height: 1.25, color: color),
              ),
              if (record?.requiresSpoof == true && targetDeviceId.isNotEmpty)
                SelectableText('Spoofing ID Required: $targetDeviceId',
                    style: TextStyle(color: color, fontSize: 13)),
            ]),
        if (detailed) HardwarePathLine(gpu, color: color),
      ]);
    }).toList();
    if (lines.isEmpty) return const SizedBox.shrink();
    return HardwareSection(
      'Graphics',
      lines,
      trailing: _GpuCompatibilityPanel(items: items),
    );
  }

  Set<String> _connectedInternalGpuNames(Map<String, dynamic> rawInfo) {
    return hardwareDevices(rawInfo['Monitor'])
        .map((entry) => _normalizeGpuName(
              safeStr(safeMap(entry.value)['Connected GPU']),
            ))
        .where((name) => name.isNotEmpty)
        .toSet();
  }

  static String _normalizeGpuName(String value) {
    return normalizeHardwareGpuDisplayName(value);
  }

  bool _isLaptopPlatform(Map<String, dynamic> rawInfo) {
    final board = safeMap(rawInfo['Motherboard']);
    final platform = safeStr(board['Platform']).toLowerCase();

    return platform == 'laptop' || platform == 'Laptop';
  }
}

class _GpuCompatibilityPanel extends StatelessWidget {
  const _GpuCompatibilityPanel({
    required this.items,
  });

  final List<_GpuCompatibilityItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    // 单Graphics：只显示Compatible性
    if (items.length == 1) {
      final item = items.first;
      if (item.isNootRxSupported) {
        return _GpuCompatibilityStatusText(
          note: CompatibilityNote.supported('NootRXSupported'),
        );
      }
      if (item.note.level == CompatibilityLevel.supported) {
        return _GpuCompatibilityStatusText(
          note: CompatibilityNote.supported('Compatible'),
        );
      }

      return _GpuCompatibilityText(item: item, showName: false);
    }

    // 多Graphics：如果全部都没有Compatible库记录，且没有白名单/规则Supported项，不Compatible
    if (items.every((item) => item.record == null) &&
        items
            .every((item) => item.note.level != CompatibilityLevel.supported) &&
        !items.any((item) => item.isLoadingCompatibility)) {
      return _GpuCompatibilityStatusText(
        note: CompatibilityNote.unsupported('Incompatible'),
      );
    }

    // 多Graphics：判断是否存在不Compatible / 有限Compatible
    final hasProblemGpu = items.any(
      (item) => item.note.level != CompatibilityLevel.supported,
    );

    // 多Graphics：如果全部Compatible，只显示一个“Compatible”
    if (!hasProblemGpu) {
      return _GpuCompatibilityStatusText(
        note: CompatibilityNote.supported(
          items.any((item) => item.isNootRxSupported) ? 'NootRXSupported' : 'Compatible',
        ),
      );
    }

    // 多Graphics：只要有一个不Compatible / 有限Compatible，列出所有GraphicsCompatible性
    final visibleItems = items;

    final colors = hardwareThemeColors(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < visibleItems.length; i++) ...[
          _GpuCompatibilityText(
            item: visibleItems[i],
            showName: true,
          ),
          if (i != visibleItems.length - 1)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Divider(
                height: 1,
                thickness: 1,
                color: colors.borderColor,
              ),
            ),
        ],
      ],
    );
  }
}

class _GpuCompatibilityText extends StatelessWidget {
  const _GpuCompatibilityText({
    required this.item,
    required this.showName,
  });

  final _GpuCompatibilityItem item;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    final colors = hardwareThemeColors(context);
    final text = item.detailText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showName && item.name.isNotEmpty) ...[
          Text(
            item.name,
            style: TextStyle(
              fontSize: 12,
              height: 1.35,
              color: colors.textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
        ],
        Text(
          text.isEmpty ? item.note.text : text,
          style: TextStyle(
            fontSize: 12,
            height: 1.35,
            color: item.note.color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _GpuCompatibilityStatusText extends StatelessWidget {
  const _GpuCompatibilityStatusText({required this.note});

  final CompatibilityNote note;

  @override
  Widget build(BuildContext context) {
    return Text(
      note.text,
      style: TextStyle(
        fontSize: 12,
        height: 1.35,
        color: note.color,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _GpuCompatibilityItem {
  const _GpuCompatibilityItem({
    required this.name,
    required this.note,
    required this.record,
    required this.isNootRxSupported,
  });

  final String name;
  final CompatibilityNote note;
  final GpuCompatibilityRecord? record;
  final bool isNootRxSupported;

  bool get isLoadingCompatibility => note.text == 'Loading compatibility information';

  String get statusText {
    return switch (note.level) {
      CompatibilityLevel.supported => 'Compatible',
      CompatibilityLevel.limited => 'Limited compatibility',
      CompatibilityLevel.unsupported => 'Incompatible',
    };
  }

  String get detailText {
    if (isNootRxSupported) return 'NootRXSupported';

    final hidden = <String>{
      name.trim(),
      record?.name.trim() ?? '',
      record?.codename.trim() ?? '',
    }..removeWhere((value) => value.isEmpty);

    final lines = note.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty && !hidden.contains(line))
        .toList();

    return lines.join('\n');
  }

  factory _GpuCompatibilityItem.from(
    Map<String, dynamic> rawInfo,
    MapEntry<String, dynamic> entry, {
    required Set<String> connectedGpuNames,
    required bool enforceInternalDisplay,
  }) {
    final gpu = safeMap(entry.value);
    final record = GpuCompatibilityData.findSync(safeStr(gpu['Device ID']));
    final baseNote = gpuEntryCompatibility(rawInfo, entry.key, gpu);
    final note = enforceInternalDisplay &&
            !_matchesConnectedInternalGpu(
                entry.key, gpu, record, connectedGpuNames)
        ? CompatibilityNote.unsupported('Incompatible: no directly connected internal display')
        : baseNote;
    return _GpuCompatibilityItem(
      name: hardwareGpuDisplayName(entry.key, gpu, record: record),
      note: note,
      record: record,
      isNootRxSupported: GpuCompatibilityData.isNootRxSupportedDeviceIdSync(
        safeStr(gpu['Device ID']),
      ),
    );
  }

  static bool _matchesConnectedInternalGpu(
    String fallbackName,
    Map<String, dynamic> gpu,
    GpuCompatibilityRecord? record,
    Set<String> connectedGpuNames,
  ) {
    final aliases = <String>{
      fallbackName,
      safeStr(gpu['Name']),
      safeStr(gpu['DeviceDesc']),
      record?.name ?? '',
    }
        .map(GpuSection._normalizeGpuName)
        .where((name) => name.isNotEmpty)
        .toSet();

    return aliases.any(connectedGpuNames.contains);
  }
}


String _gpuDeviceTypeLabel(dynamic value) {
  final type = safeStr(value);
  if (type == '核心显卡') return 'Integrated GPU';
  if (type == '独立显卡') return 'Discrete GPU';
  return type;
}
