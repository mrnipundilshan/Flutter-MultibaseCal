import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const newApp());
}

class newApp extends StatelessWidget {
  const newApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "converter",
      theme: ThemeData(
        brightness: Brightness.dark,
      ),
      home: const MyHomePage(),
    );
  }
}
