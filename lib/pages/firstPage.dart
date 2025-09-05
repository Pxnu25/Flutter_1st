import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/secondPage.dart';
import 'package:flutter_application_1/pages/thirdPage.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("First Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => const Secondpage()),
                // );
                Navigator.pushNamed(context, "/secondpage");
              },
              child: const Text("Next Page"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => const Secondpage()),
                // );
                Navigator.pushNamed(context, "/thirdpage");
              },
              child: const Text("Next to Page 3"),
            ),
          ],
        ),
      ),
    );
  }
}
