import 'dart:typed_data';

import 'color_int.dart';

extension ColorByteDataExtension on ByteData {
  /// ARGB
  int colorIntAt(
    int x,
    int y,
    int width, [
    int bytesPerColor = 4,
  ]) =>
      colorIntAtI(x + y * width, bytesPerColor);

  /// ARGB
  int colorIntAtI(int i, [int bytesPerColor = 4]) =>
      colorIntAtByteOffset(i * bytesPerColor);

  // ARGB
  void setColorInt(
    int x,
    int y,
    int width,
    int argb, [
    int bytesPerColor = 4,
  ]) =>
      setColorIntI(x + y * width, argb, bytesPerColor);

  // ARGB
  void setColorIntI(int i, int argb, [int bytesPerColor = 4]) {
    final offset = i * bytesPerColor;
    final rgba = argb.colorIntArgbToRgba;
    switch (bytesPerColor) {
      case 1:
        setUint8(offset, (rgba >> 24) & 0xFF);
      case 2:
        setUint8(offset, (rgba >> 24) & 0xFF);
        setUint8(offset + 1, (rgba >> 16) & 0xFF);
      case 3:
        setUint8(offset, (rgba >> 24) & 0xFF);
        setUint8(offset + 1, (rgba >> 16) & 0xFF);
        setUint8(offset + 2, (rgba >> 8) & 0xFF);
      case 4:
        setUint32(offset, rgba);
      default:
        throw ArgumentError('Unsupported bytesPerColor: $bytesPerColor.');
    }
  }

  /// ARGB
  int colorIntAtByteOffset(int offset, [int bytesPerColor = 4]) {
    final v = switch (bytesPerColor) {
      1 => (getUint8(offset) << 24) | 0xFF,
      2 => (getUint8(offset) << 24) | (getUint8(offset + 1) << 16) | 0xFF,
      3 => (getUint8(offset) << 24) |
          (getUint8(offset + 1) << 16) |
          (getUint8(offset + 2) << 8) |
          0xFF,
      4 => getUint32(offset),
      // ! A 64-bits unsupported for Javascript.
      // 5 => getUint64(offset) & 0x000000FFFFFFFFFF,
      // 6 => getUint64(offset) & 0x0000FFFFFFFFFFFF,
      // 7 => getUint64(offset) & 0x00FFFFFFFFFFFFFF,
      // 8 => getUint64(offset),
      _ => throw ArgumentError('Unsupported bytesPerColor: $bytesPerColor.'),
    };

    return v.colorIntRgbaToArgb;
  }
}
