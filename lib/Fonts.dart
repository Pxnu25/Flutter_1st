import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";

void main() {
  runApp(MyFont());
}

class MyFont extends StatefulWidget {
  const MyFont({super.key});

  @override
  State<MyFont> createState() => _MyFonts();
}

class _MyFonts extends State<MyFont> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Kanit Regular",
          style: TextStyle(fontFamily: "Kanit", fontSize: 30),
        ),
        Text(
          "Kanit Italic",
          style: TextStyle(
            fontFamily: "Kanit",
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),
        Text(
          "Kanit Bold",
          style: TextStyle(
            fontFamily: "Kanit",
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "Kanit Bold",
          style: TextStyle(
            fontFamily: "Kanit",
            fontSize: 30,
            fontWeight: FontWeight.w100,
          ),
        ),
        Text("Google Font -> Kanit", style: GoogleFonts.kanit(fontSize: 20)),
      ],
    );
  }
}
