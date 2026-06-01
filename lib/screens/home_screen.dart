import 'package:flutter/material.dart';

import '../data/workout_data.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/stats_card.dart';
import '../widgets/workout_card.dart';
import 'workout_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),

      appBar: AppBar(title: const Text("TrainFit"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),

              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 25, 168, 230),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  StatsCard(value: "64kg", title: "Weight"),

                  StatsCard(value: "65%", title: "Goal"),

                  StatsCard(value: "12", title: "Streak"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const CustomSearchBar(),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,

              child: Text(
                "Choose Workout",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: workoutList.length,

                itemBuilder: (context, index) {
                  final workout = workoutList[index];

                  return WorkoutCard(
                    workout: workout,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => WorkoutDetailScreen(workout: workout),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
