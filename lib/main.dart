import 'package:flutter/material.dart';
import 'package:proxifeast/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProxiFeast',
      home: Home(),
      theme: ThemeData(

      ),
    );
  }
}

