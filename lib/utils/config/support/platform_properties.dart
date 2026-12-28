import 'package:rapidefi/utils/config/models/device_properties/device_property_item.dart';

// Integrated graphics property configuration
DevicePropertyItem _deviceProperty(
  String key,
  String dataType,
  String value,
  String comment, {
  bool display = true,
}) {
  return DevicePropertyItem(
    key: key,
    dataType: dataType,
    value: value,
    comment: comment,
    display: display,
  );
}

DevicePropertyItem get framebuffer_patch_enable => _deviceProperty(
      'framebuffer-patch-enable',
      'data',
      '01000000',
      "Enable the integrated graphics framebuffer patch",
    );
DevicePropertyItem get framebuffer_unifiedmem_1536 => _deviceProperty(
      'framebuffer-unifiedmem',
      'data',
      '00000060',
      "Set graphics memory to 1536 MB (1.5 GB, Apple's default; for 3rd–10th generation Intel integrated graphics)",
    );
DevicePropertyItem get framebuffer_unifiedmem_2048 => _deviceProperty(
      'framebuffer-unifiedmem',
      'data',
      '00000080',
      "Set graphics memory to 2048 MB (2 GB, tool default; for 3rd–10th generation Intel integrated graphics)",
    );
DevicePropertyItem get framebuffer_unifiedmem_3072 => _deviceProperty(
      'framebuffer-unifiedmem',
      'data',
      '000000C0',
      "Set graphics memory to 3072 MB (3 GB; for 3rd–10th generation Intel integrated graphics)",
    );
DevicePropertyItem get framebuffer_unifiedmem_4095 => _deviceProperty(
      'framebuffer-unifiedmem',
      'data',
      '0000F0FF',
      "Set graphics memory to 4095 MB (4 GB; for 3rd–10th generation Intel integrated graphics)",
    );
DevicePropertyItem get framebuffer_cursormem_1k => _deviceProperty(
      'framebuffer-cursormem',
      'data',
      '00009000',
      "Fix display artifacts on 4th-generation Haswell systems at 1080p. This Haswell integrated-graphics patch is recommended for 1080p and lower-resolution displays.",
    );
DevicePropertyItem get framebuffer_cursormem_2k4k => _deviceProperty(
      'framebuffer-cursormem',
      'data',
      '00000003',
      "Fix display artifacts on 4th-generation Haswell systems at 2K/4K resolutions. This Haswell integrated-graphics patch is recommended for 2K and 4K displays.",
    );
DevicePropertyItem get framebuffer_memorycount_2 => _deviceProperty(
      'framebuffer-memorycount',
      'data',
      '02000000',
      "Ivy Bridge high-resolution display patch (candidate)",
    );
DevicePropertyItem get framebuffer_pipecount_2 => _deviceProperty(
      'framebuffer-pipecount',
      'data',
      '02000000',
      "Ivy Bridge high-resolution display patch (candidate)",
    );
DevicePropertyItem get framebuffer_portcount_4 => _deviceProperty(
      'framebuffer-portcount',
      'data',
      '04000000',
      "Ivy Bridge high-resolution display patch (candidate)",
    );
DevicePropertyItem get framebuffer_con0_enable => _deviceProperty(
      'framebuffer-con0-enable',
      'data',
      '01000000',
      "Enable the con0 connector patch",
    );
DevicePropertyItem get framebuffer_con1_enable => _deviceProperty(
      'framebuffer-con1-enable',
      'data',
      '01000000',
      "Enable the con1 connector patch",
    );
DevicePropertyItem get framebuffer_con2_enable => _deviceProperty(
      'framebuffer-con2-enable',
      'data',
      '01000000',
      "Enable the con2 connector patch",
    );
DevicePropertyItem get framebuffer_con3_enable => _deviceProperty(
      'framebuffer-con3-enable',
      'data',
      '01000000',
      "Enable the con3 connector patch",
    );
DevicePropertyItem get framebuffer_con1_alldata_ivy_high_res => _deviceProperty(
      'framebuffer-con1-alldata',
      'data',
      '020500000004000007040000030400000004000081000000040600000004000081000000',
      "Ivy Bridge high-resolution connector patch (candidate)",
    );
DevicePropertyItem get framebuffer_aapl00_duallink => _deviceProperty(
      'AAPL00,DualLink',
      'data',
      '01000000',
      "Sandy Bridge laptop high-resolution display patch (1600×900 and above)",
    );
DevicePropertyItem get framebuffer_singlelink => _deviceProperty(
      'framebuffer-singlelink',
      'data',
      '01000000',
      "Optional patch for Ironlake/Arrandale laptops",
    );
DevicePropertyItem get framebuffer_enable_hdmi20 => _deviceProperty(
      'enable-hdmi20',
      'data',
      '01000000',
      "Fix HDMI high-resolution output at 60 fps. In some cases, Intel integrated graphics defaults to HDMI 1.4. This option forces HDMI 2.0 for higher resolutions and refresh rates, such as 4K at 60 Hz.",
    );
DevicePropertyItem get framebuffer_hda_gfx => _deviceProperty(
      'hda-gfx',
      'string',
      'onboard-1',
      "Fix HDMI audio output. A suitable alcid is usually sufficient, but this option may help when HDMI audio does not work correctly.",
    );
DevicePropertyItem get framebuffer_disable_hdmi_patches => _deviceProperty(
      'disable-hdmi-patches',
      'data',
      '01000000',
      "Disable the digital-audio DP-to-HDMI conversion patch. Use when a DisplayPort connection is converted to HDMI and HDMI stability is affected.",
    );
DevicePropertyItem get framebuffer_force_online => _deviceProperty(
      'force-online',
      'data',
      '01000000',
      "Force all displays to remain online. May help multi-monitor integrated graphics output and prevent black screens after waking from sleep or requiring the display cable to be reconnected. Enabled by default for 6th-generation and newer Intel integrated graphics.",
    );
DevicePropertyItem get framebuffer_rps_control => _deviceProperty(
      'rps-control',
      'data',
      '01000000',
      "Improve integrated graphics performance, for example, when 4K HEVC encoding, resolution or frame rate is below expectations.",
    );
DevicePropertyItem get framebuffer_igfxfw => _deviceProperty(
      'igfxfw',
      'data',
      '02000000',
      "Enable full integrated graphics firmware loading to improve GPU utilization and performance. This option may prevent the system from booting; use with caution.",
    );
DevicePropertyItem get framebuffer_enable_hdmi_dividers_fix => _deviceProperty(
      'enable-hdmi-dividers-fix',
      'data',
      '01000000',
      "Fix a driver loop affecting 6th-generation Skylake, 7th-generation Kaby Lake and 8th-generation Coffee Lake integrated graphics when enabling an external high-resolution HDMI display. Symptoms include a black laptop screen with backlight, an unresponsive system and no external display output after connecting HDMI.",
    );
DevicePropertyItem get framebuffer_enable_cdclk_frequency_fix =>
    _deviceProperty(
      'enable-cdclk-frequency-fix',
      'data',
      '01000000',
      "Fix kernel panics on 10th-generation Ice Lake systems caused by a Core Display Clock (CDCLK) frequency that is too low.",
    );
DevicePropertyItem get framebuffer_enable_dvmt_calc_fix => _deviceProperty(
      'enable-dvmt-calc-fix',
      'data',
      '01000000',
      "Fix kernel panics on 10th-generation Ice Lake systems caused by the driver incorrectly calculating pre-allocated DVMT memory.",
    );
DevicePropertyItem get framebuffer_enable_backlight_smoother => _deviceProperty(
      'enable-backlight-smoother',
      'data',
      '01000000',
      "Adjust brightness slider behavior for smoother, more natural transitions.",
    );
DevicePropertyItem get framebuffer_enable_backlight_registers_alternative_fix =>
    _deviceProperty(
      'enable-backlight-registers-alternative-fix',
      'data',
      '01000000',
      "Fix a three-minute dim-screen issue at startup on 7th-generation Kaby Lake and 8th/9th-generation Coffee Lake laptops running macOS 13.4 or later.",
    );
DevicePropertyItem get framebuffer_enable_backlight_registers_fix =>
    _deviceProperty(
      'enable-backlight-registers-fix',
      'data',
      '01000000',
      "Fix a three-minute dim-screen issue at startup on 7th-generation Kaby Lake and 8th/9th-generation Coffee Lake laptops running macOS 13.3 or earlier.",
    );
DevicePropertyItem get framebuffer_enable_dbuf_early_optimizer =>
    _deviceProperty(
      'enable-dbuf-early-optimizer',
      'data',
      '01000000',
      "Fix 7–15 seconds of display artifacts during startup on 10th-generation Ice Lake laptops.",
    );
DevicePropertyItem get framebuffer_enable_max_pixel_clock_override =>
    _deviceProperty(
      'enable-max-pixel-clock-override',
      'data',
      '01000000',
      "提高 Intel 核显最大像素时钟上限，解除由驱动上限造成的分辨率或刷新率限制，等效 -igfxmpc。默认上限为 675 MHz，可通过 max-pixel-clock-frequency 调整（单位 Hz）；实际显示能力仍受 GPU、接口、线材和显示器限制。",
    );
DevicePropertyItem get framebuffer_aapl_GfxYTile => _deviceProperty(
      'AAPL,GfxYTile',
      'data',
      '01000000',
      "Fix integrated graphics glitches or flickering. Enabled by default when HD 530 or HD P530 is used for display output.",
    );
DevicePropertyItem get framebuffer_disable_external_gpu => _deviceProperty(
      'disable-external-gpu',
      'data',
      '01000000',
      "Disable the discrete GPU (usually needed when the discrete GPU in a dual-GPU laptop is unsupported).",
    );
DevicePropertyItem get framebuffer_enable_dpcd_max_link_rate_fix =>
    _deviceProperty(
      'enable-dpcd-max-link-rate-fix',
      'data',
      '01000000',
      "Fix incorrect maximum link-rate values reported by high-resolution laptop displays (e.g. Dell XPS 15 9570), which can cause a crash when enabling the internal display. Recommended for high-resolution laptops.",
    );
DevicePropertyItem get framebuffer_aapl00_override_no_connect =>
    _deviceProperty(
      'AAPL00,override-no-connect',
      'data',
      '',
      "向AAPL00接口(笔记本通常是内屏)注入显示器EDID,修复该接口黑屏不显示问题(注意:需要在EDID配置页,先注入显示器EDID!可以在工具“核显配置”->“显示器EDID”来补充填写EDID.B560等500系主板,在修复HDMI输出时,必须注入显示器EDID,否则大概率黑屏.某些时候,对于其他Intel平台可能会修复核显花屏,紫屏或黑屏问题)",
    );
DevicePropertyItem get framebuffer_aapl01_override_no_connect =>
    _deviceProperty(
      'AAPL01,override-no-connect',
      'data',
      '',
      "向AAPL01接口注入显示器EDID,修复该接口黑屏不显示问题(注意:需要在EDID配置页,先注入显示器EDID!可以在工具“核显配置”->“显示器EDID”来补充填写EDID.B560等500系主板,在修复HDMI输出时,必须注入显示器EDID,否则大概率黑屏.某些时候,对于其他Intel平台可能会修复核显花屏,紫屏或黑屏问题)",
    );
DevicePropertyItem get framebuffer_aapl02_override_no_connect =>
    _deviceProperty(
      'AAPL02,override-no-connect',
      'data',
      '',
      "向AAPL02接口注入显示器EDID,修复该接口黑屏不显示问题(注意:需要在EDID配置页,先注入显示器EDID!可以在工具“核显配置”->“显示器EDID”来补充填写EDID.B560等500系主板,在修复HDMI输出时,必须注入显示器EDID,否则大概率黑屏.某些时候,对于其他Intel平台可能会修复核显花屏,紫屏或黑屏问题)",
    );
DevicePropertyItem get framebuffer_enable_lspcon_support => _deviceProperty(
      'enable-lspcon-support',
      'data',
      '01000000',
      "启用LSPCON支持,核显 DisplayPort 转 HDMI 2.0 输出(需要搭配0~3号端口LSPCON信号转换器,适用于6代 Skylake ~ 10代 Comet Lake, Ice Lake英特尔平台)",
    );
DevicePropertyItem get framebuffer_framebuffer_con0_has_lspcon =>
    _deviceProperty(
      'framebuffer-con0-has-lspcon',
      'data',
      '01000000',
      "0号端口LSPCON 信号转换器(需要启用LSPCON支持)",
    );
DevicePropertyItem get framebuffer_framebuffer_con1_has_lspcon =>
    _deviceProperty(
      'framebuffer-con1-has-lspcon',
      'data',
      '01000000',
      "1号端口LSPCON 信号转换器(需要启用LSPCON支持)",
    );
DevicePropertyItem get framebuffer_framebuffer_con2_has_lspcon =>
    _deviceProperty(
      'framebuffer-con2-has-lspcon',
      'data',
      '01000000',
      "2号端口LSPCON 信号转换器(需要启用LSPCON支持)",
    );
DevicePropertyItem get framebuffer_framebuffer_con3_has_lspcon =>
    _deviceProperty(
      'framebuffer-con3-has-lspcon',
      'data',
      '01000000',
      "3号端口LSPCON 信号转换器(需要启用LSPCON支持)",
    );
DevicePropertyItem get framebuffer_fbmem => _deviceProperty(
      'framebuffer-fbmem',
      'data',
      '00009000',
      "修改framebuffer memory至9M(framebuffer内存大小,会影响高分屏,通常和framebuffer-stolenmem搭配使用)",
    );
DevicePropertyItem get framebuffer_stolenmem_1k => _deviceProperty(
      'framebuffer-stolenmem',
      'data',
      '00003001',
      "修改stolen memory至19M(适用于1080P屏幕,工具默认值.如果BIOS中有DVMT参数,建议修改至32M及以上。BIOS如果更改了DVMT参数,可以去掉此参数)",
    );
DevicePropertyItem get framebuffer_stolenmem_30m => _deviceProperty(
      'framebuffer-stolenmem',
      'data',
      '0000E001',
      "修改stolen memory至30M",
    );
DevicePropertyItem get framebuffer_stolenmem_2k => _deviceProperty(
      'framebuffer-stolenmem',
      'data',
      '00000004',
      "修改stolen memory至64M(适用于2k或4k屏幕,如果BIOS中有DVMT参数,建议修改至64M或以上。BIOS如果更改了DVMT参数,可以去掉此参数)",
    );

List<DevicePropertyItem> get _enableHdmiCon0FixItems => [
      _deviceProperty(
        'framebuffer-con0-enable',
        'data',
        '01000000',
        "Enable the con0 HDMI port (requires HDMI connector 0).",
      ),
      _deviceProperty(
        'framebuffer-con0-type',
        'data',
        '00080000',
        "HDMI connector 0; fixes HDMI black-screen issues on 6th–10th generation systems (requires the con0 HDMI port).",
      ),
    ];

List<DevicePropertyItem> get _enableHdmiCon1FixItems => [
      _deviceProperty(
        'framebuffer-con1-enable',
        'data',
        '01000000',
        "Enable the con1 HDMI port (requires HDMI connector 1).",
      ),
      _deviceProperty(
        'framebuffer-con1-type',
        'data',
        '00080000',
        "HDMI connector 1; fixes HDMI black-screen issues on 6th–10th generation systems (requires the con1 HDMI port).",
      ),
    ];

List<DevicePropertyItem> get _enableHdmiCon2FixItems => [
      _deviceProperty(
        'framebuffer-con2-enable',
        'data',
        '01000000',
        "Enable the con2 HDMI port (requires HDMI connector 2).",
      ),
      _deviceProperty(
        'framebuffer-con2-type',
        'data',
        '00080000',
        "HDMI connector 2; fixes HDMI black-screen issues on 6th–10th generation systems (requires the con2 HDMI port).",
      ),
    ];

class IgpuDevicePropertyOption {
  final String id;
  final String title;
  final String category;
  final String? exclusiveGroup;
  final String? multiSelectGroup;
  final String? mutexGroup;
  final List<DevicePropertyItem> items;

  const IgpuDevicePropertyOption({
    required this.id,
    required this.title,
    required this.category,
    required this.items,
    this.exclusiveGroup,
    this.multiSelectGroup,
    this.mutexGroup,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IgpuDevicePropertyOption && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

const igpuCategoryMemory = 'Graphics Memory / DVMT';
const igpuCategoryHaswell = '4th-Generation Haswell Options';
const igpuCategoryIvyBridge = '3代 Ivy Bridge high-resolution display patch (candidate)';
const igpuCategorySandyBridge = '2nd-Generation Sandy Bridge High-Resolution Patches';
const igpuCategoryArrandale = '1st-Generation Arrandale Laptop Patches';
const igpuCategoryHdmi = 'HDMI / Connector Fixes';
const igpuCategoryIceLake = '10th-Generation Ice Lake Fixes';
const igpuCategoryCommon = 'General Fixes';

IgpuDevicePropertyOption _option({
  required String id,
  required String title,
  required String category,
  required List<DevicePropertyItem> items,
  String? exclusiveGroup,
  String? multiSelectGroup,
  String? mutexGroup,
}) {
  return IgpuDevicePropertyOption(
    id: id,
    title: title,
    category: category,
    items: items,
    exclusiveGroup: exclusiveGroup,
    multiSelectGroup: multiSelectGroup,
    mutexGroup: mutexGroup,
  );
}

List<IgpuDevicePropertyOption> selectableIGPUDevicePropertyOptions() {
  final hdmiCon0Options = _enableHdmiCon0FixItems;
  final hdmiCon1Options = _enableHdmiCon1FixItems;
  final hdmiCon2Options = _enableHdmiCon2FixItems;

  return [
    _option(
      id: 'dvmt_32m_1080p',
      title: framebuffer_stolenmem_1k.comment ?? '',
      category: igpuCategoryMemory,
      exclusiveGroup: 'dvmt',
      items: [framebuffer_stolenmem_1k, framebuffer_fbmem],
    ),
    _option(
      id: 'stolenmem_30m',
      title: 'Set stolen memory to 30 MB (for some 2.5K–3K high-resolution displays. If DVMT was changed in BIOS, this option can be omitted).',
      category: igpuCategoryMemory,
      exclusiveGroup: 'dvmt',
      items: [framebuffer_stolenmem_30m],
    ),
    _option(
      id: 'stolenmem_2k',
      title: framebuffer_stolenmem_2k.comment ?? '',
      category: igpuCategoryMemory,
      exclusiveGroup: 'dvmt',
      items: [framebuffer_stolenmem_2k],
    ),
    _option(
      id: 'unifiedmem_1536',
      title: framebuffer_unifiedmem_1536.comment ?? '',
      category: igpuCategoryMemory,
      exclusiveGroup: 'unifiedmem',
      items: [framebuffer_unifiedmem_1536],
    ),
    _option(
      id: 'unifiedmem_2048',
      title: framebuffer_unifiedmem_2048.comment ?? '',
      category: igpuCategoryMemory,
      exclusiveGroup: 'unifiedmem',
      items: [framebuffer_unifiedmem_2048],
    ),
    _option(
      id: 'unifiedmem_3072',
      title: framebuffer_unifiedmem_3072.comment ?? '',
      category: igpuCategoryMemory,
      exclusiveGroup: 'unifiedmem',
      items: [framebuffer_unifiedmem_3072],
    ),
    _option(
      id: 'unifiedmem_4095',
      title: framebuffer_unifiedmem_4095.comment ?? '',
      category: igpuCategoryMemory,
      exclusiveGroup: 'unifiedmem',
      items: [framebuffer_unifiedmem_4095],
    ),
    _option(
      id: 'haswell_cursormem_1080p',
      title: framebuffer_cursormem_1k.comment ?? '',
      category: igpuCategoryHaswell,
      exclusiveGroup: 'haswell_cursormem',
      items: [framebuffer_cursormem_1k],
    ),
    _option(
      id: 'haswell_cursormem_2k4k',
      title: framebuffer_cursormem_2k4k.comment ?? '',
      category: igpuCategoryHaswell,
      exclusiveGroup: 'haswell_cursormem',
      items: [framebuffer_cursormem_2k4k],
    ),
    _option(
      id: 'ivy_bridge_high_res',
      title: 'Ivy Bridge laptop high-resolution display patch (1600×900 and above)',
      category: igpuCategoryIvyBridge,
      items: [
        framebuffer_memorycount_2,
        framebuffer_pipecount_2,
        framebuffer_portcount_4,
        framebuffer_stolenmem_2k,
        framebuffer_con1_enable,
        framebuffer_con1_alldata_ivy_high_res,
      ],
    ),
    _option(
      id: 'sandy_bridge_duallink',
      title: framebuffer_aapl00_duallink.comment ?? '',
      category: igpuCategorySandyBridge,
      items: [framebuffer_aapl00_duallink],
    ),
    _option(
      id: 'ironlake_singlelink',
      title: framebuffer_singlelink.comment ?? '',
      category: igpuCategoryArrandale,
      items: [framebuffer_singlelink],
    ),
    _option(
      id: 'hdmi_con0_type',
      title: 'Enable the con0 HDMI connector-type fix for black screens, purple screens and audio issues on 6th–10th generation systems.',
      category: igpuCategoryHdmi,
      multiSelectGroup: 'hdmi_type_patch',
      mutexGroup: 'hdmi_connector_mode',
      items: hdmiCon0Options,
    ),
    _option(
      id: 'hdmi_con1_type',
      title: 'Enable the con1 HDMI connector-type fix for black screens, purple screens and audio issues on 6th–10th generation systems.',
      category: igpuCategoryHdmi,
      multiSelectGroup: 'hdmi_type_patch',
      mutexGroup: 'hdmi_connector_mode',
      items: hdmiCon1Options,
    ),
    _option(
      id: 'hdmi_con2_type',
      title: 'Enable the con2 HDMI connector-type fix for black screens, purple screens and audio issues on 6th–10th generation systems.',
      category: igpuCategoryHdmi,
      multiSelectGroup: 'hdmi_type_patch',
      mutexGroup: 'hdmi_connector_mode',
      items: hdmiCon2Options,
    ),
    _option(
      id: 'ice_lake_dbuf_early_optimizer_fixes',
      title: framebuffer_enable_dbuf_early_optimizer.comment ?? '',
      category: igpuCategoryIceLake,
      items: [
        framebuffer_enable_dbuf_early_optimizer,
      ],
    ),
    _option(
      id: 'ice_lake_calc_fixes',
      title: framebuffer_enable_dvmt_calc_fix.comment ?? '',
      category: igpuCategoryIceLake,
      items: [
        framebuffer_enable_dvmt_calc_fix,
      ],
    ),
    _option(
      id: 'ice_lake_cdclk_fixes',
      title: framebuffer_enable_cdclk_frequency_fix.comment ?? '',
      category: igpuCategoryIceLake,
      items: [
        framebuffer_enable_cdclk_frequency_fix,
      ],
    ),
    _option(
      id: 'ice_lake_4k_clock',
      title:
          '提高 Intel 核显最大像素时钟上限（等效 -igfxmpc），解除驱动上限造成的分辨率或刷新率限制；默认上限 675 MHz。',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_max_pixel_clock_override],
    ),
    _option(
      id: 'hdmi20',
      title: framebuffer_enable_hdmi20.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_hdmi20],
    ),
    _option(
      id: 'force_online',
      title: framebuffer_force_online.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_force_online],
    ),
    _option(
      id: 'rps_control',
      title: framebuffer_rps_control.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_rps_control],
    ),
    _option(
      id: 'igfxfw',
      title: framebuffer_igfxfw.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_igfxfw],
    ),
    _option(
      id: 'hda_gfx',
      title: framebuffer_hda_gfx.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_hda_gfx],
    ),
    _option(
      id: 'disable_hdmi_patches',
      title: framebuffer_disable_hdmi_patches.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_disable_hdmi_patches],
    ),
    _option(
      id: 'hdmi_dividers_fix',
      title: framebuffer_enable_hdmi_dividers_fix.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_hdmi_dividers_fix],
    ),
    _option(
      id: 'backlight_smoother',
      title: framebuffer_enable_backlight_smoother.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_backlight_smoother],
    ),
    _option(
      id: 'backlight_registers_alternative_fix',
      title:
          framebuffer_enable_backlight_registers_alternative_fix.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_backlight_registers_alternative_fix],
    ),
    _option(
      id: 'backlight_registers_fix',
      title: framebuffer_enable_backlight_registers_fix.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_backlight_registers_fix],
    ),
    _option(
      id: 'gfx_y_tile',
      title: framebuffer_aapl_GfxYTile.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_aapl_GfxYTile],
    ),
    _option(
      id: 'disable_external_gpu',
      title: framebuffer_disable_external_gpu.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_disable_external_gpu],
    ),
    _option(
      id: 'dpcd_max_link_rate_fix',
      title: framebuffer_enable_dpcd_max_link_rate_fix.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_dpcd_max_link_rate_fix],
    ),
    _option(
      id: 'aapl00_override_no_connect',
      title: framebuffer_aapl00_override_no_connect.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_aapl00_override_no_connect],
    ),
    _option(
      id: 'aapl01_override_no_connect',
      title: framebuffer_aapl01_override_no_connect.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_aapl01_override_no_connect],
    ),
    _option(
      id: 'aapl02_override_no_connect',
      title: framebuffer_aapl02_override_no_connect.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_aapl02_override_no_connect],
    ),
    _option(
      id: 'lspcon_support',
      title: framebuffer_enable_lspcon_support.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_enable_lspcon_support],
    ),
    _option(
      id: 'con0_lspcon',
      title: framebuffer_framebuffer_con0_has_lspcon.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_framebuffer_con0_has_lspcon],
    ),
    _option(
      id: 'con1_lspcon',
      title: framebuffer_framebuffer_con1_has_lspcon.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_framebuffer_con1_has_lspcon],
    ),
    _option(
      id: 'con2_lspcon',
      title: framebuffer_framebuffer_con2_has_lspcon.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_framebuffer_con2_has_lspcon],
    ),
    _option(
      id: 'con3_lspcon',
      title: framebuffer_framebuffer_con3_has_lspcon.comment ?? '',
      category: igpuCategoryCommon,
      items: [framebuffer_framebuffer_con3_has_lspcon],
    ),
  ];
}

List<IgpuDevicePropertyOption> selectableIGPUDevicePropertyOptionsForPlatform(
  String platformCode,
) {
  return selectableIGPUDevicePropertyOptions();
}

Set<DevicePropertyItem> selectableIGPUDeviceProperties() {
  final deviceProperties = <String, DevicePropertyItem>{};
  for (final option in selectableIGPUDevicePropertyOptions()) {
    for (final item in option.items) {
      deviceProperties[_propertyIdentity(item)] = item;
    }
  }
  return deviceProperties.values.toSet();
}

String _propertyIdentity(DevicePropertyItem item) =>
    '${item.key}|${item.dataType}|${item.value}';
