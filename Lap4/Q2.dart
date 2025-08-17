//Q2
abstract class Shape {
  double area();
  double perimeter();
  void printshape();
}

class Circle extends Shape {
  double r;
  double pi;
  Circle(this.pi, this.r);
  double area() => pi * (r * r);

  double perimeter() => 2 * pi * r;

  @override
  void printshape() {
    print('Circle: Area = ${area()}, Perimeter = ${perimeter()}');
  }
}

class Rectangle extends Shape {
  double width;
  double length;
  Rectangle(this.length, this.width);
  double area() => width * length;

  double perimeter() => 2 * (width + length);

  @override
  void printshape() {
    print('Rectangle: Area = ${area()}, Perimeter = ${perimeter()}');
  }
}

class Triangle extends Shape {
  double a, b, c;
  Triangle(this.a, this.b, this.c);
  double area() => (a + b + c) / 3;

  double perimeter() => a + b + c;

  @override
  void printshape() {
    print('Triangle: Area = ${area()}, Perimeter = ${perimeter()}');
  }
}

void main() {
  Triangle triangle = Triangle(5.5, 9.5, 3.5);
  Circle circle = Circle(3.14, 5);
  Rectangle rectangle = Rectangle(3.5, 4.5);
  List<Shape> shapes = [triangle, circle, rectangle];
  for (var shape in shapes) {
    shape.printshape();
  }
  ;
}
