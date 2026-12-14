import 'package:dart_helpers/dart_helpers.dart';
import 'package:test/test.dart';

void main() {
  test('Anchor1D uses value equality', () {
    const anchor = Anchor1D(0);

    expect(anchor, Anchor1D.left);
    expect(anchor.hashCode, Anchor1D.left.hashCode);
    expect(anchor.byLeft, isTrue);
    expect('left'.buildAnchor1D.byLeft, isTrue);
  });

  test('Anchor2D uses value equality', () {
    const anchor = Anchor2D(0, 0);

    expect(anchor, Anchor2D.topLeft);
    expect(anchor.hashCode, Anchor2D.topLeft.hashCode);
    expect(anchor.byLeft, isTrue);
    expect('topLeft'.buildAnchor2D.byLeft, isTrue);
  });
}
