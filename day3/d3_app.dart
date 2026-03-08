import 'package:flutter/material.dart';
import 'screen1.dart';

class Day3App extends StatelessWidget {
  const Day3App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Screen1(),
    );
  }
}