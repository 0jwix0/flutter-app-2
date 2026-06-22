import 'models/point.dart';
import 'models/shape.dart';
import 'models/circle.dart';
import 'models/rectangle.dart';
import 'models/geometric_design.dart';

void main() {
  // --- Point tests ---
  Point p1 = Point(x: 10, y: 20);
  Point p2 = Point(x: 70, y: 34);

  print('P1: $p1');
  print('P2: $p2');
  print('Distance: ${p1.distanceTo(p2)}');

  // const canonicalization
  Point p3 = Point(x: 10, y: 20);
  print('Identical (same values): ${identical(p1, p3)}');

  // copyWith
  Point p4 = p1.copyWith(y: 2);
  print('Copy with new y: $p4');

  // fromList factory
  Point p5 = Point.fromList([7, 90]);
  print('From list: $p5');

  // JSON round-trip
  var json = p1.toJson();
  print('To JSON: $json');
  Point p6 = Point.fromJson(json);
  print('From JSON: $p6');

  // --- Shape tests ---
  Shape cercle = Circle(p1: p1, p2: p2);
  Shape rectangle = Rectangle(
    p1: Point(x: 55, y: 99),
    p2: Point(x: 45, y: 12),
  );

  print('\n--- Circle ---');
  print(cercle);
  print('Area: ${cercle.area}');
  print('Perimeter: ${cercle.perimeter}');

  if (cercle is Circle) {
    print('Radius: ${cercle.radius}');
  }

  print('\n--- Rectangle ---');
  print(rectangle);
  print('Area: ${rectangle.area}');
  print('Perimeter: ${rectangle.perimeter}');

  // --- GeometricDesign ---
  var design = GeometricDesign();
  design.add(cercle);
  design.add(rectangle);

  print('\n--- All shapes ---');
  design.show();

  print('--- JSON ---');
  print(design.toJson());
}
