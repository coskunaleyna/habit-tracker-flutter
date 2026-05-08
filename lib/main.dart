import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Habit {
  String name;
  bool isDone;

  Habit({required this.name, this.isDone = false});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Habit> habits = [
    Habit(name: "Spor"),
    Habit(name: "Kitap"),
    Habit(name: "Su iç"),
  ];

  void addHabit(String name) {
    setState(() {
      habits.add(Habit(name: name));
    });
  }

  void showAddDialog() {
    String newHabit = "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Yeni alışkanlık"),
          content: TextField(
            onChanged: (value) {
              newHabit = value;
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("İptal"),
            ),
            TextButton(
              onPressed: () {
                if (newHabit.isNotEmpty) {
                  addHabit(newHabit);
                }
                Navigator.pop(context);
              },
              child: const Text("Ekle"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Today")),
      body: ListView(
        children: habits.map((habit) {
          return CheckboxListTile(
            title: Text(habit.name),
            value: habit.isDone,
            onChanged: (val) {
              setState(() {
                habit.isDone = val!;
              });
            },
          );
        }).toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
