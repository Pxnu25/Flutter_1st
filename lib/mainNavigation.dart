import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/firstPage.dart';
import 'package:flutter_application_1/pages/secondPage.dart';
import 'package:flutter_application_1/pages/thirdPage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Firstpage(),
      routes: {
        "/firstpage": (context) => const Firstpage(),
        "/secondpage": (context) => const Secondpage(),
        "/thirdpage": (context) => const Thirdpage(),
      },
    );
  }
}
