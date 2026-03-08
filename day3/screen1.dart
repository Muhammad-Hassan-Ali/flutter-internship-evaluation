import 'package:flutter/material.dart';
import 'screen2.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {

  TextEditingController nameController = TextEditingController();
  TextEditingController scoreController = TextEditingController();

  void submitData() {

    String name = nameController.text;
    int score = int.parse(scoreController.text);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Screen2(name: name, score: score),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Student Form")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Enter Name",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: scoreController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Score",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: submitData,
              child: const Text("Submit"),
            ),

          ],
        ),
      ),
    );
  }
}