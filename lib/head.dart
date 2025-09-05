// Ctrl + Alt + i -> Format Document / Copilot
// Ctrl + Alt + L -> Reformat Code

import 'package:flutter/material.dart';

// enum similar class
enum Roles { guest, staff, member } // instance

enum Vehicle {
  car(passenger: 5, carbonKM: 400), // instance
  bus(passenger: 30, carbonKM: 1000); // instance

  final int passenger;
  final int carbonKM;

  // Constructor
  const Vehicle({required this.passenger, required this.carbonKM});

  // => is return
  int get carbonFootPrint => (carbonKM / passenger).round();
}

void main() {
  var userRole = Roles.guest;
  var isGuest = userRole == Roles.guest;
  debugPrint("$isGuest");

  Vehicle v = Vehicle.bus;
  debugPrint("${v.passenger} ${v.carbonKM}");
  debugPrint("Carbon FootPrint: ${v.carbonFootPrint}");

  // late String country;
  // country = "U.S.";
  // debugPrint("Mobile, $country");

  // final String firstName = "Pxnu";
  // final lastName = "Jannu";
  // const base = 1.1;
  // const double height = 1.1;
  // debugPrint("Name: $firstName $lastName");
  // debugPrint("Area: ${base * height}");

  // int intNumber = 13;
  // double intNum = 1.2;
  // num firstNum = 25.27;
  // var firstVar = "Alert";

  // debugPrint(intNumber.toString()); // convert to string
  // debugPrint(intNum.toStringAsFixed(2)); // convert to string and fixed float
  // debugPrint(firstNum.toString());
  // debugPrint(firstVar);

  // String firstString = "Dart";
  // var secondVariable = 100;

  // debugPrint(firstString.toUpperCase());
  // debugPrint(firstString.length.toString());
  // debugPrint(firstString.runtimeType.toString()); // Check data type
  // debugPrint(secondVariable.runtimeType.toString());

  // var firstPerson = Person();
  // debugPrint("ID: ${firstPerson.id}, Department: ${firstPerson.dept}");

  // var email = "user@gmail.com";
  // bool isAdmin = email == "admin@gmail.com";
  // debugPrint(isAdmin.toString());

  // List<String> items = ["First Aid", "Madekit", "Painkiller"];
  // var myList = [1, 2, 3];

  // debugPrint("Items: ${items[2]}");
  // debugPrint("$myList");
  // debugPrint("Count Length: ${items.length.toString()}");

  // Set<String> items = {"First Aid", "Madekit", "Painkiller"};
  // debugPrint("Value in Set: $items");
  // debugPrint("Value in Set by Index: ${items.elementAt(1)}");

  // // Var in Set
  // var name = <String>{};
  // debugPrint("$name");
  // name.add("P4nu");
  // name.add("Pxnu");
  // name.add("PtzS");
  // name.addAll(items);
  // debugPrint("$name");

  // Map<int, String> info = {1: "John", 2: "Louis", 3: "Enzo"};

  // debugPrint("${info[3]}");
  // info[6] = "John";
  // debugPrint("$info");

  // var gifts = {"First": "Phone"};
  // debugPrint("$gifts");
  // gifts["Second"] = "Computer";
  // gifts["Third"] = "Watch";
  // debugPrint("$gifts");
}

class Person {
  final id = 65;
  final dept = "CoC";
}
