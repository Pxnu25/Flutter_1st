import 'package:flutter/material.dart';
import 'package:flutter_application_1/Fonts.dart';
// import 'package:flutter_application_1/MyImage.dart';
// import 'package:flutter_application_1/Widget2.dart';

void main() {
  runApp(MyGrid());
}

class MyGrid extends StatelessWidget {
  const MyGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(
            0xFF2B2B2B,
          ), // Use 0xFF if can't use only colors code
          title: Text("Grid View", style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: MyFont(),
      ),
    );
  }
}

class GridV extends StatefulWidget {
  const GridV({super.key});

  @override
  State<GridV> createState() => _GridtState();
}

class _GridtState extends State<GridV> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 64,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
      ),
      itemBuilder: (context, index) => Container(
        color: Colors.green,
        margin: const EdgeInsets.all(2),
        child: Center(child: Text("Item $index")),
      ),
    );
  }
}
