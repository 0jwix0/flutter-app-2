import 'point.dart';

abstract class Shape {
  final Point p1;
  final Point p2;

  Shape({required this.p1, required this.p2});

  double get perimeter;
  double get area;
  Map<String, dynamic> toJson();

  @override
  String toString() => 'Shape(p1: $p1, p2: $p2)';
}
