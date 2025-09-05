import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/* class Point {
  double x;
  double y;

  // Generative constructor
  Point(this.x, this.y);

  static double distanceBtween(Point p1, Point p2) {
    var dx = p1.x - p2.x;
    var dy = p1.y - p2.y;
    return sqrt(dx * dx + dy * dy);
  }
}
*/

// void main() {
//   var point1 = Point(2, 2);
//   var point2 = Point(4, 4);
//   debugPrint("Distance: ${Point.distanceBtween(point1, point2)}");
// }

// class Student {
//   String name;
//   int age;

//   // Constructor
//   Student(this.name, this.age);

//   factory Student.fromJson(Map<String, dynamic> json) {
//     return Student(json["name"], json["age"].toInt());
//   }
// }

// void main() {
//   var myJson = {"name": "Pxnu Jannu", "age": 20};
//   debugPrint("My name is ${Student.fromJson(myJson).name}");
//   debugPrint("My age is ${Student.fromJson(myJson).age}");
// }

// var lst = [3, 4, 5];
// getPerson(String name, int age) {
//   debugPrint("Name: $name\nAge: $age");
// }

// // add(int x, int, y) { return x + y };
// int add(int x, int y) => x + y; // Short Hand

// void main() {
//   getPerson("Pxnu", 22);
//   for (var item in lst) {
//     debugPrint(add(item, 2).toString());
//   }
// }

// void main() {
//   debugPrint("First");
//   Future.delayed(const Duration(seconds: 3), () => debugPrint("Second"));
//   debugPrint("Third");
//   debugPrint("Fourth");
// }

// Future<String> getUserName() async {
//   return Future.delayed(
//     const Duration(seconds: 3),
//     () => throw Exception("Failed: Invalid User"),
//   );
// }

// void main() {
//   debugPrint("Start");
//   getUserName().then((val) => debugPrint(val));
//   debugPrint("End");
// }

Future<String> getUserName() async {
  return Future.delayed(const Duration(seconds: 3), () => "Pxnu");
}

void getData() async {
  await getUserName()
      .then((val) => debugPrint(val))
      .catchError((err) => debugPrint(err.toString()));
}

void main() {
  debugPrint("Start");
  // getUserName().then((val) => debugPrint(val));
  getData();
  debugPrint("End");
}
