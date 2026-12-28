import 'enum_meta.dart';
import 'enum_codec.dart';

enum CsrSetting {
  none(
    nvramValue: '',
    text: EnumText(
      title: '',
    ),
  ),
  enabled(
    nvramValue: '00000000',
    text: EnumText(
      title: 'Enable SIP for stronger system security. Recommended when OCLP patches for graphics, Wi-Fi and other drivers are not needed.',
    ),
  ),
  partialDisabled(
    nvramValue: '03080000',
    text: EnumText(
      title: 'Disable SIP — Option 1',
      description: 'Partially disables SIP. Recommended when OCLP patches are needed for graphics, Wi-Fi or other drivers on macOS Big Sur and later.',
    ),
  ),
  fullyDisabled(
    nvramValue: 'FF0F0000',
    text: EnumText(
      title: 'Disable SIP — Option 2',
      description: 'Fully disables SIP. Prefer this option when OCLP patches are needed for graphics, Wi-Fi or other drivers on macOS Big Sur and later.',
    ),
  );

  const CsrSetting({
    required this.nvramValue,
    required this.text,
  });

  final String nvramValue;
  final EnumText text;

  String get value {
    if (this == CsrSetting.none) return '';

    if (text.description.isEmpty) {
      return text.title;
    }

    if (text.description.isEmpty) {
      return text.title;
    }

    return '${text.title}(${text.description})';
  }

  bool get needsAmfiBypass {
    return this == CsrSetting.partialDisabled ||
        this == CsrSetting.fullyDisabled;
  }

  static CsrSetting fromJson(Object? raw) {
    return EnumCodec.decode(
      raw,
      values,
      fallback: CsrSetting.none,
      ignoreCase: true,
      aliases: {
        'CsrSetting.none': CsrSetting.none,
        'CSRSETTING.nil': CsrSetting.none,
        'nil': CsrSetting.none,
        'CsrSetting.enabled': CsrSetting.enabled,
        'CSRSETTING.CSR00000000': CsrSetting.enabled,
        'CSR00000000': CsrSetting.enabled,
        'CsrSetting.partialDisabled': CsrSetting.partialDisabled,
        'CSRSETTING.CSR03080000': CsrSetting.partialDisabled,
        'CSR03080000': CsrSetting.partialDisabled,
        'CsrSetting.fullyDisabled': CsrSetting.fullyDisabled,
        'CSRSETTING.CSRFF0F0000': CsrSetting.fullyDisabled,
        'CSRFF0F0000': CsrSetting.fullyDisabled,
      },
    );
  }

  String toJson() => EnumCodec.encode(this);
}
