import 'color_int.dart';

extension ColorStringExt on String {
  int get toColorInt {
    final hexColor = _normalizedColorHex;
    if (hexColor == null) {
      return defaultColorInt;
    }

    return int.parse('0x$hexColor');
  }

  bool get isColor => _normalizedColorHex != null;

  String? get _normalizedColorHex {
    var hexColor = startsWith('#') ? substring(1) : this;
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    if (hexColor.length != 8 || !RegExp(r'^[0-9a-fA-F]+$').hasMatch(hexColor)) {
      return null;
    }

    return hexColor;
  }
}
