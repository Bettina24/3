import 'package:flutter/material.dart';

void main() => runApp(const CodingApp());

class CodingApp extends StatelessWidget {
  const CodingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Programming Tutorials",
      home: TutorialPage(),
    );
  }
}

// Tutorial model
class Tutorial {
  final String title;
  final String language;
  final int id;

  Tutorial({required this.title, required this.language, required this.id});
}

// Sample list of tutorials
final List<Tutorial> tutorials = [
  Tutorial(title: "Intro to Dart", language: "Dart", id: 101),
  Tutorial(title: "Variables in Dart", language: "Dart", id: 102),
  Tutorial(title: "Loops in Dart", language: "Dart", id: 103),
  Tutorial(title: "Intro to Python", language: "Python", id: 201),
  Tutorial(title: "Functions in Python", language: "Python", id: 202),
  Tutorial(title: "Intro to C", language: "C", id: 301),
  Tutorial(title: "Pointers in C", language: "C", id: 302),
];

class TutorialPage extends StatelessWidget {
  const TutorialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Programming Tutorials"),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: tutorials.length,
        itemBuilder: (context, index) {
          final tutorial = tutorials[index];
          return Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.indigo.shade100,
                  child: Text(
                    tutorial.language[0],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(
                  tutorial.title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                subtitle: Text("ID: ${tutorial.id}"),
                trailing: Text(
                  tutorial.language,
                  style: const TextStyle(color: Colors.grey),
                ),
                onTap: () {
                  // Show a SnackBar when tapped
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Selected: ${tutorial.title}"),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                onLongPress: () {
                  // Show a Dialog when long-pressed
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Tutorial Selected"),
                      content: Text("You tapped on: ${tutorial.title}"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}