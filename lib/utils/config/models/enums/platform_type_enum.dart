import 'enum_meta.dart';
import 'enum_codec.dart';

enum PlatformType {
  desktop(
    text: EnumText(
      title: 'Desktop',
    ),
  ),
  laptop(
    text: EnumText(
      title: 'Laptop',
    ),
  ),
  nuc(
    text: EnumText(
      title: 'Mini PC',
    ),
  ),
  hedt(
    text: EnumText(
      title: 'Server',
    ),
  );

  const PlatformType({
    required this.text,
  });

  final EnumText text;

  String get value => text.title;

  static PlatformType fromJson(Object? raw) {
    return EnumCodec.decode(
      raw,
      values,
      fallback: PlatformType.desktop,
      ignoreCase: true,
    );
  }

  String toJson() => EnumCodec.encode(this);
}
