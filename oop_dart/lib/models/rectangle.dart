import 'shape.dart';

class Rectangle extends Shape {
  Rectangle({required super.p1, required super.p2});

  double get width => (p2.x - p1.x).abs();
  double get height => (p2.y - p1.y).abs();

  @override
  double get area => width * height;

  @override
  double get perimeter => 2 * (width + height);

  @override
  Map<String, dynamic> toJson() => {
        'type': 'rectangle',
        'p1': p1.toJson(),
        'p2': p2.toJson(),
      };

  @override
  String toString() => 'Rectangle(topLeft: $p1, bottomRight: $p2)';
}
