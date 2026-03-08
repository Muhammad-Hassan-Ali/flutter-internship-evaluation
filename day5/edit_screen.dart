import 'package:flutter/material.dart';

class EditScreen extends StatelessWidget {

  final String name;
  final bool done;

  const EditScreen({
    super.key,
    required this.name,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Project")),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              name,
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            Text(
              done ? "Already Completed" : "Not Completed",
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Mark Complete"),
            )

          ],
        ),
      ),
    );
  }
}