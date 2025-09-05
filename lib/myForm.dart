import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_application_1/customForm.dart';
import 'package:flutter_application_1/mySnackbar.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("App"),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: Mysnackbar(),
      ),
    );
  }
}
