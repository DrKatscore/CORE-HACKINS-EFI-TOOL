import '../../models/enums/enum_meta.dart';
import '../../models/enums/enum_codec.dart';

enum MotherboardVendor {
  intel,
  amd,
}

enum SpecialMotherboard {
  // 通用
  none(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: '',
    ),
  ),

  amdNormal(
    vendor: MotherboardVendor.amd,
    text: EnumText(
      title: 'Standard Motherboard',
    ),
  ),
  amdB550A520(
    vendor: MotherboardVendor.amd,
    text: EnumText(
      title: 'B850, B650, B550 and A520 motherboards; 550-series chipset laptops',
    ),
  ),
  amdTrx40(
    vendor: MotherboardVendor.amd,
    text: EnumText(
      title: 'TRX40 Motherboards',
    ),
  ),
  amdX570(
    vendor: MotherboardVendor.amd,
    text: EnumText(
      title: 'X570 Motherboards',
    ),
  ),
  amdX470B450(
    vendor: MotherboardVendor.amd,
    text: EnumText(
      title: 'X470 or B450 Motherboards with BIOS updated in late 2020 or later',
    ),
  ),

  intelS6(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: '6-Series Chipsets',
      description: 'Select for Intel 3rd-generation CPUs paired with 6-series chipsets (e.g. H61, HM65)',
    ),
  ),
  intelS7(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: '7-Series Chipsets',
      description: 'Select for Intel 2nd-generation CPUs paired with 7-series chipsets (e.g. B75, HM76)',
    ),
  ),
  intelOem(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: 'H110, B150, B250, Q270 and similar',
      description: 'Some OEM motherboards have USB ownership release issues because EHCI Hand-off does not work',
    ),
  ),
  intelZ390(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: 'Z390',
    ),
  ),
  intelB460(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: 'B460',
    ),
  ),
  intelZ490(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: 'Z490 and similar boards with BIOS updated in 2020',
    ),
  ),
  intelZ590(
    vendor: MotherboardVendor.intel,
    text: EnumText(
      title: 'Z590',
    ),
  );

  const SpecialMotherboard({
    required this.vendor,
    required this.text,
  });

  final MotherboardVendor vendor;
  final EnumText text;

  String get value {
    if (text.description.isEmpty) {
      return text.title;
    }
    return '${text.title}(${text.description})';
  }

  static List<SpecialMotherboard> byVendor(MotherboardVendor vendor) {
    return values.where((item) => item.vendor == vendor).toList();
  }

  static List<SpecialMotherboard> get intelValues {
    return byVendor(MotherboardVendor.intel);
  }

  static List<SpecialMotherboard> get amdValues {
    return byVendor(MotherboardVendor.amd);
  }

  static SpecialMotherboard fromJson(Object? raw) {
    return EnumCodec.decode(
      raw,
      values,
      fallback: SpecialMotherboard.none,
      ignoreCase: true,
      aliases: {
        'AMDMLB.nomal': SpecialMotherboard.amdNormal,
        'AMDMLB.normal': SpecialMotherboard.amdNormal,
        'nomal': SpecialMotherboard.amdNormal,
        'normal': SpecialMotherboard.amdNormal,
        'Standard Motherboard': SpecialMotherboard.amdNormal,
        'AMDMLB.b550AndA520': SpecialMotherboard.amdB550A520,
        'b550AndA520': SpecialMotherboard.amdB550A520,
        'B850, B650, B550 and A520 motherboards; 550-series chipset laptops': SpecialMotherboard.amdB550A520,
        'AMDMLB.trx40': SpecialMotherboard.amdTrx40,
        'trx40': SpecialMotherboard.amdTrx40,
        'TRX40 Motherboards': SpecialMotherboard.amdTrx40,
        'AMDMLB.x570': SpecialMotherboard.amdX570,
        'x570': SpecialMotherboard.amdX570,
        'X570 Motherboards': SpecialMotherboard.amdX570,
        'AMDMLB.x470': SpecialMotherboard.amdX470B450,
        'x470': SpecialMotherboard.amdX470B450,
        'X470 or B450 Motherboards with BIOS updated in late 2020 or later': SpecialMotherboard.amdX470B450,
        'SpecialMainBoard.nil': SpecialMotherboard.none,
        'nil': SpecialMotherboard.none,
        '': SpecialMotherboard.none,
        'SpecialMainBoard.S6': SpecialMotherboard.intelS6,
        'S6': SpecialMotherboard.intelS6,
        '6-Series Chipsets(Intel 3代CPU,6-Series Chipsets(例如:H61,HM65)混合时勾选)':
            SpecialMotherboard.intelS6,
        'SpecialMainBoard.S7': SpecialMotherboard.intelS7,
        'S7': SpecialMotherboard.intelS7,
        '7-Series Chipsets(Intel 2代CPU,7-Series Chipsets(例如:B75,HM76)混合时勾选)':
            SpecialMotherboard.intelS7,
        'SpecialMainBoard.OEM': SpecialMotherboard.intelOem,
        'OEM': SpecialMotherboard.intelOem,
        'H110, B150, B250, Q270 and similar(Some OEM motherboards have USB ownership release issues because EHCI Hand-off does not work)':
            SpecialMotherboard.intelOem,
        'SpecialMainBoard.Z390': SpecialMotherboard.intelZ390,
        'Z390': SpecialMotherboard.intelZ390,
        'SpecialMainBoard.B460': SpecialMotherboard.intelB460,
        'B460': SpecialMotherboard.intelB460,
        'SpecialMainBoard.Z490': SpecialMotherboard.intelZ490,
        'Z490': SpecialMotherboard.intelZ490,
        'Z490 and similar boards with BIOS updated in 2020': SpecialMotherboard.intelZ490,
        'SpecialMainBoard.Z590': SpecialMotherboard.intelZ590,
        'Z590': SpecialMotherboard.intelZ590,
      },
    );
  }

  String toJson() => EnumCodec.encode(this);
}
