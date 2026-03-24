import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/workout.dart';

class ProgressTrackerScreen extends StatefulWidget {
  const ProgressTrackerScreen({super.key});

  @override
  State<ProgressTrackerScreen> createState() =>
      _ProgressTrackerScreenState();
}

class _ProgressTrackerScreenState extends State<ProgressTrackerScreen> {
  List<Workout> workouts = [];
  int streak = 0;

  @override
  void initState() {
    super.initState();
    loadWorkouts();
  }

  Future<void> loadWorkouts() async {
    final data = await DBHelper.getWorkouts();

    setState(() {
      workouts = data;
      streak = calculateStreak(data);
    });
  }

  int calculateStreak(List<Workout> workouts) {
    if (workouts.isEmpty) return 0;

    int streak = 1;

    for (int i = 0; i < workouts.length - 1; i++) {
      DateTime current = DateTime.parse(workouts[i].date);
      DateTime next = DateTime.parse(workouts[i + 1].date);

      if (current.difference(next).inDays == 1) {
        streak++;
      } else {
        break;
      }
    }

    return streak;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("🔥 Streak: $streak days"),

        Expanded(
          child: ListView.builder(
            itemCount: workouts.length,
            itemBuilder: (context, index) {
              final w = workouts[index];

              return ListTile(
                title: Text("Workout ${index + 1}"),
                subtitle: Text("${w.date} • ${w.duration} min"),
              );
            },
          ),
        ),
      ],
    );
  }
}