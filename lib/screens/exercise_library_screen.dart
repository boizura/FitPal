import 'package:flutter/material.dart';
import 'package:fitpal/database_helper.dart';
import '../models/exercise.dart';

class ExerciseLibraryScreen extends StatefulWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  State<ExerciseLibraryScreen> createState() =>
      _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends State<ExerciseLibraryScreen> {
  List<Exercise> allExercises = [];
  List<Exercise> filteredExercises = [];

  String selectedFilter = "All";

  @override
  void initState() {
    super.initState();
    loadExercises();
  }

  Future<void> loadExercises() async {
    final data = await DBHelper.getExercises();

    setState(() {
      allExercises = data;
      filteredExercises = data;
    });
  }

  void searchExercises(String query) {
    final results = allExercises.where((e) {
      return e.name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredExercises = results;
    });
  }

  void filterExercises(String muscle) {
    setState(() {
      selectedFilter = muscle;

      if (muscle == "All") {
        filteredExercises = allExercises;
      } else {
        filteredExercises =
            allExercises.where((e) => e.muscle == muscle).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        TextField(
          decoration: const InputDecoration(
            hintText: "Search exercises...",
          ),
          onChanged: searchExercises,
        ),

        DropdownButton<String>(
          value: selectedFilter,
          items: ["All", "Chest", "Legs", "Back", "Arms", "Shoulders"]
              .map((m) => DropdownMenuItem(value: m, child: Text(m)))
              .toList(),
          onChanged: (value) {
            if (value != null) filterExercises(value);
          },
        ),

        Expanded(
          child: ListView.builder(
            itemCount: filteredExercises.length,
            itemBuilder: (context, index) {
              final exercise = filteredExercises[index];

              return ListTile(
                title: Text(exercise.name),
                subtitle: Text(exercise.muscle),
              );
            },
          ),
        ),
      ],
    );
  }
}