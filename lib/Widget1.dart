import 'package:flutter/material.dart';
import 'package:flutter_application_1/Widget2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.amber[50],
        appBar: AppBar(
          backgroundColor: Colors.grey,
          title: const Text("MyAppBar"),
          centerTitle: true,
          leading: const Icon(Icons.menu),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.logout)),
          ],
        ),
        body: const MyList(),
      ),
    );
  }
}
