import 'package:vector_math/vector_math.dart';

/// See [Anchor2DExt].
class Anchor2D {
  const Anchor2D(this.x, this.y);

  static const topLeft = Anchor2D(0.0, 0.0);
  static const topCenter = Anchor2D(0.5, 0.0);
  static const topRight = Anchor2D(1.0, 0.0);
  static const centerLeft = Anchor2D(0.0, 0.5);
  static const center = Anchor2D(0.5, 0.5);
  static const centerRight = Anchor2D(1.0, 0.5);
  static const bottomLeft = Anchor2D(0.0, 1.0);
  static const bottomCenter = Anchor2D(0.5, 1.0);
  static const bottomRight = Anchor2D(1.0, 1.0);

  final double x;
  final double y;

  Vector2 toVector2() => Vector2(x, y);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Anchor2D && x == other.x && y == other.y;

  @override
  int get hashCode => Object.hash(x, y);
}
