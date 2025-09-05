import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.redAccent,
          // can config brightness: Brightness.dark for dark theme
          brightness: MediaQuery.of(
            context,
          ).platformBrightness, // Change theme with OS in phone setting.
        ),
        textTheme: TextTheme(
          displayLarge: const TextStyle(
            fontSize: 60,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: GoogleFonts.pressStart2p(
            fontSize: 25,
            fontStyle: FontStyle.italic,
          ),
          bodyMedium: GoogleFonts.prompt(),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text("App Bar"), centerTitle: true),
        body: BodyTheme(),
        floatingActionButton: Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurpleAccent,
            ),
          ),
          child: FloatingActionButton(
            onPressed: () {},
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}

class BodyTheme extends StatelessWidget {
  const BodyTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(20),
          color: Theme.of(context).colorScheme.secondaryContainer,
          child: Text(
            "Apply the define theme",
            style: Theme.of(context).textTheme.displayLarge!.copyWith(),
          ),
        ),
        Container(
          padding: EdgeInsets.all(20),
          color: Theme.of(context).colorScheme.primaryFixedDim,
          child: Text(
            "Title Large",
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Theme.of(context).colorScheme.onError,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.all(20),
          color: Theme.of(context).colorScheme.secondaryContainer,
          child: Text(
            "Body Medium",
            style: TextStyle(color: Colors.grey, fontSize: 20),
          ),
        ),
      ],
    );
  }
}
