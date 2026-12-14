import 'dart:typed_data';

import 'package:dart_helpers/dart_helpers.dart';
import 'package:test/test.dart';

void main() {
  test('color strings validate hexadecimal digits', () {
    expect('zzzzzz'.isColor, isFalse);
    expect('zzzzzz'.toColorInt, defaultColorInt);
    expect('#abcdef'.isColor, isTrue);
    expect('#abcdef'.toColorInt, 0xFFABCDEF);
    expect('#80abcdef'.toColorInt, 0x80ABCDEF);
  });

  test('RGB hex serialization omits the alpha channel', () {
    expect(0xFF123456.colorIntToRgbString, '123456');
    expect(0x00123456.colorIntToArgbString, '00123456');
  });

  test('partial byte colors round trip without touching adjacent bytes', () {
    final data = ByteData(4);
    data.setUint8(3, 0xEE);

    data.setColorIntI(0, 0xAA112233, 3);

    expect(data.getUint8(0), 0x11);
    expect(data.getUint8(1), 0x22);
    expect(data.getUint8(2), 0x33);
    expect(data.getUint8(3), 0xEE);

    final color = data.colorIntAtByteOffset(0, 3);
    expect(color.colorIntRed, 0x11);
    expect(color.colorIntGreen, 0x22);
    expect(color.colorIntBlue, 0x33);
    expect(color.colorIntAlpha, 0xFF);
  });
  test('RGBA and ARGB integer conversions round trip', () {
    const argb = 0xAA112233;

    expect(argb.colorIntArgbToRgba, 0x112233AA);
    expect(argb.colorIntArgbToRgba.colorIntRgbaToArgb, argb);
  });
}
