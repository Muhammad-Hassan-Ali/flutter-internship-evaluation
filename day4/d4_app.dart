import 'package:flutter/material.dart';

class Day4App extends StatelessWidget {
  const Day4App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TaskScreen(),
    );
  }
}

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {

  List<String> tasks = [];

  TextEditingController taskController = TextEditingController();

  void addTask() {

    if (taskController.text.isEmpty) return;

    setState(() {
      tasks.add(taskController.text);
    });

    taskController.clear();
  }

  void deleteTask(int index) {

    setState(() {
      tasks.removeAt(index);
    });
  }

  void clearAll() {

    setState(() {
      tasks.clear();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Day 4 - Task List"),
        actions: [
          IconButton(
            onPressed: clearAll,
            icon: const Icon(Icons.delete),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: const InputDecoration(
                      labelText: "Enter Task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addTask,
                  child: const Text("Add"),
                )

              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {

                  return ListTile(
                    title: Text(tasks[index]),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        deleteTask(index);
                      },
                    ),
                  );

                },
              ),
            )

          ],
        ),
      ),
    );
  }
}