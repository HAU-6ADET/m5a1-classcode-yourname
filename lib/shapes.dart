// M5A1 part 1: the Shape classes. Follow the demo: make Shape abstract and
// make Circle and Rectangle override area().
// You will need `import 'dart:math';` for pi.
// Read README.md for the rules. The tests check this file.
class Shape {
  double area() => 0;
}

class Circle extends Shape {
  final double radius;
  Circle(this.radius);
}

class Rectangle extends Shape {
  final double width;
  final double height;
  Rectangle(this.width, this.height);
}
