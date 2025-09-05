import 'package:flutter/material.dart';

class Mysnackbar extends StatelessWidget {
  const Mysnackbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("My Snackbar"),
              duration: Duration(milliseconds: 3500),
              action: SnackBarAction(
                label: "MyAction",
                onPressed: () {
                  debugPrint("Action Click");
                },
              ),
            ),
          );
        },
        child: const Text("Show Snackbar"),
      ),
    );
  }
}
