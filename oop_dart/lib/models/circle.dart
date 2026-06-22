import 'dart:math';
import 'shape.dart';

class Circle extends Shape {
  Circle({required super.p1, required super.p2});

  double get radius => p1.distanceTo(p2);

  @override
  double get area => pi * radius * radius;

  @override
  double get perimeter => 2 * pi * radius;

  @override
  Map<String, dynamic> toJson() => {
        'type': 'circle',
        'p1': p1.toJson(),
        'p2': p2.toJson(),
      };

  @override
  String toString() => 'Circle(center: $p1, point: $p2)';
}
