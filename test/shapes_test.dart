import 'dart:io';
import 'dart:math';

import 'package:m5a1/shapes.dart';
import 'package:test/test.dart';

void main() {
  group('Shape, Circle and Rectangle', () {
    test('Shape is an abstract class with an abstract area()', () {
      final source = File('lib/shapes.dart').readAsStringSync();
      expect(source, matches(RegExp(r'abstract\s+class\s+Shape')), reason: 'Make Shape abstract.');
      expect(source, matches(RegExp(r'double\s+area\s*\(\s*\)\s*;')),
          reason: 'Declare `double area();` in Shape with no body.');
    });

    test('a circle keeps its radius', () => expect(Circle(2).radius, equals(2)));
    test('a rectangle keeps its width and height', () {
      final r = Rectangle(3, 4);
      expect([r.width, r.height], equals([3, 4]));
    });

    test('a circle of radius 2 has an area of pi times 4', () {
      expect(Circle(2).area(), closeTo(pi * 4, 0.0001));
    });

    test('a rectangle of 3 by 4 has an area of 12', () {
      expect(Rectangle(3, 4).area(), closeTo(12, 0.0001));
    });

    test('each subclass marks area() with @override', () {
      final source = File('lib/shapes.dart').readAsStringSync();
      expect('@override'.allMatches(source).length, greaterThanOrEqualTo(2),
          reason: 'Circle and Rectangle each override area() and should say so.');
    });

    test('a list of Shape totals the areas of different shapes', () {
      final List<Shape> shapes = [Circle(1), Rectangle(2, 5), Circle(3)];
      final total = shapes.fold<double>(0, (sum, s) => sum + s.area());
      expect(total, closeTo(pi + 10 + pi * 9, 0.0001));
    });
  });
}
