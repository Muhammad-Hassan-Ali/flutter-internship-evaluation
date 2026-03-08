import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {

  final String name;
  final int score;

  const Screen2({
    super.key,
    required this.name,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Result")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Name: $name", style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 10),

            Text("Score: $score", style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Back"),
            )

          ],
        ),
      ),
    );
  }
}