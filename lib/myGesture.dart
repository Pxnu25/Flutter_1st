import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text("MyApp"),
          centerTitle: true,
        ),
        body: Center(
          child: GestureDetector(
            onTap: () => {debugPrint("User Tap Tap")},
            onDoubleTap: () => {debugPrint("User double Tap")},
            onLongPress: () => {debugPrint("User Long Press")},
          ),
        ),
      ),
    );
  }
}
