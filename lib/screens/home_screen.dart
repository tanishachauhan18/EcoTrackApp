import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/habit.dart';

class HomeScreen extends StatelessWidget {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EcoTrack – Daily Green Habits'),
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder<List<Habit>>(
        future: apiService.fetchHabits(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error loading data'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No habits found'));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              Habit habit = snapshot.data![index];
              return Card(
                margin: EdgeInsets.all(8),
                elevation: 4,
                child: ListTile(
                  leading: Icon(Icons.eco, color: Colors.green),
                  title: Text(
                    habit.title,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(habit.description),
                ),
              );
            },
          );
        },
      ),
    );
  }
}