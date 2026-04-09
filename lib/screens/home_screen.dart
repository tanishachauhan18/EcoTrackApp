import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../services/database_helper.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Habit> habits = [];

  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadHabits();
  }

  Future<void> loadHabits() async {
    final data = await DatabaseHelper.instance.getHabits();
    setState(() {
      habits = data;
    });
  }

  Future<void> addHabit() async {
    if (titleController.text.isEmpty) return;

    final habit = Habit(
      title: titleController.text,
      description: descController.text,
    );

    await DatabaseHelper.instance.insertHabit(habit);

    titleController.clear();
    descController.clear();

    loadHabits();
  }

  Future<void> deleteHabit(int id) async {
    await DatabaseHelper.instance.deleteHabit(id);
    loadHabits();
  }

  Future<void> updateHabit(Habit habit) async {
    titleController.text = habit.title;
    descController.text = habit.description;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Update Habit"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController),
            TextField(controller: descController),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final updatedHabit = Habit(
                id: habit.id,
                title: titleController.text,
                description: descController.text,
              );

              await DatabaseHelper.instance.updateHabit(updatedHabit);

              Navigator.pop(context);
              titleController.clear();
              descController.clear();
              loadHabits();
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EcoTrack – Daily Green Habits'),
      ),
      body: Column(
        children: [
          // INPUT
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(labelText: 'Habit Title'),
                ),
                TextField(
                  controller: descController,
                  decoration: InputDecoration(labelText: 'Description'),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: addHabit,
                  child: Text('Add Habit'),
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(habit.title),
                    subtitle: Text(habit.description),
                    leading: Icon(Icons.eco, color: Colors.green),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => updateHabit(habit),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteHabit(habit.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}