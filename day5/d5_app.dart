import 'package:flutter/material.dart';
import 'edit_screen.dart';

class Day5App extends StatelessWidget {
  const Day5App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProjectScreen(),
    );
  }
}

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {

  List<Map<String, dynamic>> projects = [
    {"name": "Flutter App", "done": false},
    {"name": "Website", "done": false},
    {"name": "Database Design", "done": false},
  ];

  void openProject(int index) async {

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditScreen(
          name: projects[index]["name"],
          done: projects[index]["done"],
        ),
      ),
    );

    if (result != null) {
      setState(() {
        projects[index]["done"] = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Day 5 - Projects")),

      body: ListView.builder(
        itemCount: projects.length,
        itemBuilder: (context, index) {

          return ListTile(
            title: Text(projects[index]["name"]),

            subtitle: Text(
              projects[index]["done"] ? "Completed" : "Pending",
            ),

            trailing: const Icon(Icons.arrow_forward),

            onTap: () {
              openProject(index);
            },
          );

        },
      ),
    );
  }
}