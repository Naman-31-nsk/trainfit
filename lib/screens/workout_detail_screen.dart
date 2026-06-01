import 'package:flutter/material.dart';

import '../models/workout_model.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final WorkoutModel workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(workout.name)),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              workout.image,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Text(
              workout.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            Text("Duration : ${workout.duration}"),

            Text("Difficulty : ${workout.difficulty}"),

            const SizedBox(height: 20),

            const ListTile(
              leading: Icon(Icons.check_circle),
              title: Text("Warm Up"),
            ),

            const ListTile(
              leading: Icon(Icons.check_circle),
              title: Text("Main Workout"),
            ),

            const ListTile(
              leading: Icon(Icons.check_circle),
              title: Text("Cool Down"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},

              child: const Text("Start Workout"),
            ),
          ],
        ),
      ),
    );
  }
}
