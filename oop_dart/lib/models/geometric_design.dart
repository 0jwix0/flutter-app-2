import 'shape.dart';
import 'circle.dart';
import 'rectangle.dart';

class GeometricDesign {
  final List<Shape> shapes = [];

  void add(Shape shape) {
    shapes.add(shape);
  }

  Map<String, dynamic> toJson() {
    return {
      'shapes': shapes.map((shape) => shape.toJson()).toList(),
    };
  }

  void show() {
    for (var shape in shapes) {
      print(shape);
      print('Area: ${shape.area}');
      print('Perimeter: ${shape.perimeter}');
      if (shape is Circle) {
        print('Radius: ${shape.radius}');
      } else if (shape is Rectangle) {
        print('Width: ${shape.width}');
        print('Height: ${shape.height}');
      }
      print('---');
    }
  }
}
