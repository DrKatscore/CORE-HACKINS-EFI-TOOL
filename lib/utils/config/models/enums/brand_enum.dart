import 'enum_meta.dart';
import 'enum_codec.dart';

enum Brand {
  none(
    text: EnumText(
      title: '',
    ),
  ),
  asus(
    text: EnumText(
      title: 'ASUS',
      description: 'ASUS',
    ),
  ),
  gigabyte(
    text: EnumText(
      title: 'GIGABYTE',
      description: 'GIGABYTE',
    ),
  ),
  asrock(
    text: EnumText(
      title: 'ASRock',
      description: 'ASRock',
    ),
  ),
  msi(
    text: EnumText(
      title: 'MSI',
      description: 'MSI',
    ),
  ),
  dell(
    text: EnumText(
      title: 'Dell',
      description: 'Dell',
    ),
  ),
  lenovo(
    text: EnumText(
      title: 'Lenovo',
      description: 'Lenovo',
    ),
  ),
  vaio(
    text: EnumText(
      title: 'Sony',
      description: 'VAIO',
    ),
  ),
  hp(
    text: EnumText(
      title: 'HP',
      description: 'HP',
    ),
  ),
  chrome(
    text: EnumText(
      title: 'Google',
      description: 'Chromebook',
    ),
  ),
  microsoft(
    text: EnumText(
      title: 'Microsoft',
      description: 'Microsoft Surface',
    ),
  );

  const Brand({
    required this.text,
  });

  final EnumText text;

  String get value {
    if (text.title.isEmpty) return '';
    if (text.description.isEmpty) return text.title;
    return '${text.title}(${text.description})';
  }

  static Brand fromJson(Object? raw) {
    return EnumCodec.decode(
      raw,
      values,
      fallback: Brand.none,
      ignoreCase: true,
      aliases: {
        'nil': Brand.none,
        'Brand.nil': Brand.none,
        'none': Brand.none,
        'Brand.none': Brand.none,
        'Brand.asus': Brand.asus,
        'Brand.Gigabyte': Brand.gigabyte,
        'Gigabyte': Brand.gigabyte,
        'Brand.AsRock': Brand.asrock,
        'AsRock': Brand.asrock,
        'Brand.msi': Brand.msi,
        'Brand.dell': Brand.dell,
        'Brand.lenovo': Brand.lenovo,
        'Lenovo': Brand.lenovo,
        'Brand.vaio': Brand.vaio,
        'Brand.hp': Brand.hp,
        'Brand.chrome': Brand.chrome,
        'Brand.Microsoft': Brand.microsoft,
        'Microsoft': Brand.microsoft,
        'ASUS(ASUS)': Brand.asus,
        'GIGABYTE(GIGABYTE)': Brand.gigabyte,
        'ASRock(ASRock)': Brand.asrock,
        'MSI(MSI)': Brand.msi,
        'Dell(Dell)': Brand.dell,
        'Lenovo(Lenovo)': Brand.lenovo,
        'Sony(VAIO)': Brand.vaio,
        'HP(HP)': Brand.hp,
        'Google(Chromebook)': Brand.chrome,
        'Microsoft(Microsoft Surface)': Brand.microsoft,
      },
    );
  }

  String toJson() => EnumCodec.encode(this);
}
