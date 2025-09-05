import "package:flutter/material.dart";

void main() {
  runApp(MyImage());
}

class MyImage extends StatelessWidget {
  const MyImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.network(
          "https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg",
        ),
        const SizedBox(height: 50),
        Image.asset("assets/images/images.jpg"),
      ],
    );
  }
}
