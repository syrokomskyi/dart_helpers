import 'package:dart_helpers/dart_helpers.dart';
import 'package:test/test.dart';

void main() {
  test('nullable vector converters preserve null as null', () {
    const converter = Vector2JsonNullConverter();
    const intConverter = Vector2IntJsonNullConverter();

    expect(converter.toJson(null), isNull);
    expect(converter.fromJson(null), isNull);
    expect(intConverter.toJson(null), isNull);
    expect(intConverter.fromJson(null), isNull);
  });
}
