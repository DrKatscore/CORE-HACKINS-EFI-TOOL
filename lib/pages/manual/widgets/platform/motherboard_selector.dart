import 'package:fluent_ui/fluent_ui.dart' hide Checkbox, FilledButton;
import 'package:flutter/material.dart' hide Colors, Tooltip;
import 'package:oktoast/oktoast.dart';
import 'package:rapidefi/pages/shared/widgets/expander_card.dart';
import 'package:rapidefi/utils/config/models/motherboard/mbconf_model.dart';
import 'package:rapidefi/utils/config/support/mbconf_service.dart';

/// Motherboard Model选择 + 可勾选条目应用 Widget
/// 外观与 SMBIOS、核显等区块保持一致（ExpanderCard + ComboBox）
class MotherboardSelectorWidget extends StatefulWidget {
  final Function(List<MbConfSelectableItem> selected)? onApply;

  const MotherboardSelectorWidget({super.key, this.onApply});

  @override
  State<MotherboardSelectorWidget> createState() =>
      _MotherboardSelectorWidgetState();
}

class _MotherboardSelectorWidgetState
    extends State<MotherboardSelectorWidget> {
  List<MbConfPlatform> _platforms = [];
  bool _navLoading = true;

  String? _selPlatform;
  String? _selVendor;
  String? _selModel;

  MbConfEntry? _entry;
  bool _entryLoading = false;
  Set<int> _checked = {};

  @override
  void initState() {
    super.initState();
    _loadNav();
  }

  Future<void> _loadNav() async {
    final nav = await MbConfService.instance.loadNav();
    if (mounted) {
      setState(() {
        _platforms = nav;
        _navLoading = false;
      });
    }
  }

  Future<void> _loadEntry() async {
    if (_selPlatform == null || _selVendor == null || _selModel == null) return;
    setState(() => _entryLoading = true);
    final entry = await MbConfService.instance
        .getEntry(_selPlatform!, _selVendor!, _selModel!);
    if (mounted) {
      setState(() {
        _entry = entry;
        _entryLoading = false;
        _checked = Set<int>.from(
            List.generate(entry?.items.length ?? 0, (i) => i));
      });
    }
  }

  void _onPlatformChanged(String? v) => setState(() {
        _selPlatform = v;
        _selVendor = null;
        _selModel = null;
        _entry = null;
        _checked = {};
      });

  void _onVendorChanged(String? v) => setState(() {
        _selVendor = v;
        _selModel = null;
        _entry = null;
        _checked = {};
      });

  void _onModelChanged(String? v) {
    setState(() {
      _selModel = v;
      _entry = null;
      _checked = {};
    });
    if (v != null) _loadEntry();
  }

  void _toggleAll(bool select) {
    if (_entry == null) return;
    setState(() {
      _checked = select
          ? Set<int>.from(
              List.generate(_entry!.items.length, (i) => i))
          : {};
    });
  }

  void _apply() {
    if (_entry == null || _checked.isEmpty) return;
    final selected = _checked.map((i) => _entry!.items[i]).toList();
    widget.onApply?.call(selected);
    showToast('Applied ${selected.length} configuration items from ${_displayLabel(_selModel!)}',
        duration: const Duration(seconds: 3));
  }

  // ─────────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final vendorList = _platforms
            .where((p) => p.name == _selPlatform)
            .firstOrNull
            ?.vendors ??
        [];
    final modelList =
        vendorList.where((v) => v.name == _selVendor).firstOrNull?.models ?? [];

    return ExpanderCard(
      // "详细信息" 区域：条目勾选列表（仅在选中主板后显示）
      header: const Text('Select configuration items to apply'),
      expander: (_entry != null || _entryLoading)
          ? _buildExpanderContent()
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── 标题行 ──────────────────────────────────────────
          Row(children: [
            const Text(
              'Motherboard Model:',
              style:
                  TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10),
            Text(
              _selModel != null
                  ? 'Selected: ${_displayLabel(_selModel!)}'
                  : '(Choose a motherboard model and select the settings to apply)',
              style: TextStyle(
                fontSize: 13,
                color: _selModel != null
                    ? null
                    : FluentTheme.of(context).resources.textFillColorSecondary,
              ),
            ),
          ]),
          const SizedBox(height: 12),
          // ── 三级 ComboBox ────────────────────────────────────
          if (_navLoading)
            const Center(child: ProgressRing())
          else
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // Platform Generation
                _buildComboBox<String>(
                  label: 'Platform Generation',
                  width: 300,
                  value: _selPlatform,
                  items: _platforms
                      .map((p) => ComboBoxItem(
                          value: p.name,
                          child: Text(_displayLabel(p.name),
                              overflow: TextOverflow.ellipsis)))
                      .toList(),
                  onChanged: _onPlatformChanged,
                ),
                // Brand
                _buildComboBox<String>(
                  label: 'Brand',
                  width: 150,
                  value: _selVendor,
                  items: vendorList
                      .map((v) => ComboBoxItem(
                          value: v.name, child: Text(_displayLabel(v.name))))
                      .toList(),
                  onChanged: vendorList.isEmpty ? null : _onVendorChanged,
                ),
                // Motherboard Model
                _buildComboBox<String>(
                  label: 'Motherboard Model',
                  width: 320,
                  value: _selModel,
                  items: modelList
                      .map((m) => ComboBoxItem(
                          value: m,
                          child: Text(_displayLabel(m),
                              overflow: TextOverflow.ellipsis)))
                      .toList(),
                  onChanged: modelList.isEmpty ? null : _onModelChanged,
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _displayLabel(String value) {
    const translations = <String, String>{
      '华硕': 'ASUS',
      '技嘉': 'GIGABYTE',
      '华为': 'Huawei',
      '荣耀': 'Honor',
      '联想': 'Lenovo',
      '微星': 'MSI',
      '七彩虹': 'Colorful',
      '昂达': 'Onda',
      '精粤': 'JGINYUE',
      '戴尔': 'Dell',
      '惠普': 'HP',
      '神州战神': 'Hasee Gaming',
      '神州': 'Hasee',
      '富士通': 'Fujitsu',
      'Intel主板': 'Intel Motherboard',
      '小新': 'Xiaoxin',
      'Acer-Swift310代U': 'Acer Swift 3 (10th Gen U-series)',
      '启天': 'Qitian',
      '天逸': 'Tianyi',
      '支持安装macOS': 'Supports macOS ',
      '及以下': ' and earlier',
      '核显': 'Integrated Graphics',
      '主板': 'Motherboard',
      '笔记本': 'Laptop',
      '一体机': 'All-in-One',
      '通用': 'Generic',
      '12代': '12th Gen',
      '10代': '10th Gen',
      '9代': '9th Gen',
      '8代': '8th Gen',
      '7代': '7th Gen',
      '代U': ' Gen U',
      '六核': '6-core',
      '免驱网卡地址引起重启卡住解决':
          'Fix boot hangs caused by the driver-free network adapter address',
      '驱动声卡需要': 'Audio driver required',
      '官方': 'Official',
      '正式版': 'Stable Release',
      '最新': 'Latest',
      '～': '–',
      '、': ' / ',
    };
    var label = value;
    for (final entry in translations.entries) {
      label = label.replaceAll(entry.key, entry.value);
    }
    return label;
  }

  // ── ComboBox 封装 ───────────────────────────────────────────────────────
  Widget _buildComboBox<T>({
    required String label,
    required double width,
    required T? value,
    required List<ComboBoxItem<T>> items,
    required ValueChanged<T?>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: FluentTheme.of(context).resources.textFillColorSecondary,
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: width,
          child: ComboBox<T>(
            isExpanded: true,
            value: value,
            placeholder: const Text('Please select'),
            items: items,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  // ── 展开区域内容 ─────────────────────────────────────────────────────────
  Widget _buildExpanderContent() {
    if (_entryLoading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: ProgressRing()),
      );
    }
    final items = _entry!.items;
    final allSel = _checked.length == items.length;
    final noneSel = _checked.isEmpty;

    // 按 category 分组
    final grouped = <MbItemCategory, List<int>>{};
    for (var i = 0; i < items.length; i++) {
      grouped.putIfAbsent(items[i].category, () => []).add(i);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 全选行
          _buildSelectAllRow(allSel, noneSel, items.length),
          const SizedBox(height: 4),
          // 各分组
          ...grouped.entries
              .map((e) => _buildGroup(e.key, e.value, items)),
          const SizedBox(height: 8),
          // 应用按钮
          _buildApplyBar(),
        ],
      ),
    );
  }

  Widget _buildSelectAllRow(bool allSel, bool noneSel, int total) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _toggleAll(!allSel),
        borderRadius: BorderRadius.circular(4),
        child: Row(children: [
          Checkbox(
            tristate: true,
            value: allSel ? true : noneSel ? false : null,
            onChanged: (v) => _toggleAll(v == true),
          ),
          const Text('Select All / Select None',
              style:
                  TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
          Text(
            '(${_checked.length}/$total selected)',
            style: TextStyle(
              fontSize: 12,
              color: FluentTheme.of(context).resources.textFillColorSecondary,
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildGroup(
    MbItemCategory cat,
    List<int> indices,
    List<MbConfSelectableItem> items,
  ) {
    final groupAllSel = indices.every(_checked.contains);
    final groupNoneSel = indices.every((i) => !_checked.contains(i));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 分组标题
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => setState(() => groupAllSel
                ? _checked.removeAll(indices)
                : _checked.addAll(indices)),
            borderRadius: BorderRadius.circular(4),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(children: [
                Checkbox(
                  tristate: true,
                  value: groupAllSel
                      ? true
                      : groupNoneSel
                          ? false
                          : null,
                  onChanged: (v) => setState(() => v == true
                      ? _checked.addAll(indices)
                      : _checked.removeAll(indices)),
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize:
                      MaterialTapTargetSize.shrinkWrap,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _catColor(cat).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _catLabel(cat),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _catColor(cat),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
        ...indices.map((idx) => _buildRow(idx, items[idx])),
        const SizedBox(height: 2),
      ],
    );
  }

  Widget _buildRow(int idx, MbConfSelectableItem item) {
    final checked = _checked.contains(idx);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => setState(
            () => checked ? _checked.remove(idx) : _checked.add(idx)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          child: Row(children: [
            Checkbox(
              value: checked,
              onChanged: (v) => setState(() =>
                  v == true ? _checked.add(idx) : _checked.remove(idx)),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            Expanded(
              child: Text(
                item.label,
                style: const TextStyle(
                    fontSize: 12, fontFamily: 'monospace'),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildApplyBar() {
    return Row(mainAxisAlignment: MainAxisAlignment.end, children: [
      Button(
        onPressed: () => _toggleAll(false),
        child: const Text('Clear Selection'),
      ),
      const SizedBox(width: 8),
      FilledButton(
        onPressed: _checked.isNotEmpty ? _apply : null,
        child: Text('Apply Selected (${_checked.length})'),
      ),
    ]);
  }

  // ── 辅助 ─────────────────────────────────────────────────────────────────
  String _catLabel(MbItemCategory cat) => switch (cat) {
        MbItemCategory.acpiAdd      => 'ACPI',
        MbItemCategory.kextAdd      => 'Kext',
        MbItemCategory.kernelPatch  => 'Kernel.Patch',
        MbItemCategory.kernelQuirk  => 'Kernel.Quirks',
        MbItemCategory.booterQuirk  => 'Booter.Quirks',
        MbItemCategory.dpPath       => 'DeviceProperties',
        MbItemCategory.miscBoot     => 'Misc.Boot',
        MbItemCategory.miscSecurity => 'Misc.Security',
        MbItemCategory.nvramGuid    => 'NVRAM',
        MbItemCategory.platformInfo => 'PlatformInfo',
        MbItemCategory.uefiQuirk    => 'UEFI.Quirks',
      };

  Color _catColor(MbItemCategory cat) => switch (cat) {
        MbItemCategory.acpiAdd      => const Color(0xFF2196F3), // blue
        MbItemCategory.kextAdd      => const Color(0xFF9C27B0), // purple
        MbItemCategory.kernelPatch  => const Color(0xFFF44336), // red
        MbItemCategory.kernelQuirk  => const Color(0xFFFF9800), // orange
        MbItemCategory.booterQuirk  => const Color(0xFF009688), // teal
        MbItemCategory.dpPath       => const Color(0xFF1565C0), // dark blue
        MbItemCategory.miscBoot     => const Color(0xFF795548), // brown
        MbItemCategory.miscSecurity => const Color(0xFFE65100), // deep orange
        MbItemCategory.nvramGuid    => const Color(0xFF4CAF50), // green
        MbItemCategory.platformInfo => const Color(0xFF00BCD4), // cyan
        MbItemCategory.uefiQuirk    => const Color(0xFFE91E63), // pink
      };
}
