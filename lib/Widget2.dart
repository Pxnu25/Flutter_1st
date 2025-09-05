import 'package:flutter/material.dart';

class MyList extends StatefulWidget {
  const MyList();

  @override
  State<MyList> createState() => _MyListState();
}

class _MyListState extends State<MyList> {
  final List<String> entries = <String>["A", "B", "C"];
  final List<int> colorCodes = <int>[800, 500, 100];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: entries.length,
      itemBuilder: (context, index) => Container(
        height: 50,
        color: Colors.blue[colorCodes[index]],
        child: Center(child: Text("Entry ${entries[index]}")),
      ),
      separatorBuilder: (BuildContext context, index) => const Divider(),
    );
  }
}
