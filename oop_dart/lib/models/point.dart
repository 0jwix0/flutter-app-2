import 'dart:math';

class Point {
  final double x;
  final double y;

  const Point({required this.x, required this.y});

  double distanceTo(Point p) {
    double a = p.x - x;
    double b = p.y - y;
    return sqrt(a * a + b * b);
  }

  @override
  String toString() => 'Point($x, $y)';

  Point copyWith({double? x, double? y}) {
    return Point(
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }

  factory Point.fromList(List<double> data) {
    return Point(x: data[0], y: data[1]);
  }

  factory Point.fromJson(Map<String, dynamic> json) {
    return Point(x: json['x'] as double, y: json['y'] as double);
  }

  Map<String, dynamic> toJson() => {'x': x, 'y': y};
}
