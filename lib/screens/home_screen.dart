import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/quest.dart';
import 'exercise_library_screen.dart';
import 'progress_tracker_screen.dart';
import 'quest_screen.dart';
import 'settings_screens.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) toggleTheme;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Quest> quests = [];

  @override
  void initState() {
    super.initState();
    loadQuests();
  }

  Future<void> loadQuests() async {
    final data = await DBHelper.getQuests();
    setState(() {
      quests = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("FitDuo Dashboard"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Home"),
              Tab(text: "Quest"),
              Tab(text: "Workouts"),
              Tab(text: "History"),
              Tab(text: "Settings"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            HomeTab(quests: quests),
            QuestScreen(onUpdate: loadQuests),
            const ExerciseLibraryScreen(),
            const ProgressTrackerScreen(),
            SettingsScreen(
              isDarkMode: widget.isDarkMode,
              toggleTheme: widget.toggleTheme,
            ),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final List<Quest> quests;

  const HomeTab({super.key, required this.quests});

  @override
  Widget build(BuildContext context) {
    Quest? quest = quests.isNotEmpty ? quests.first : null;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "🔥 Workout Streak",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),
          const Text("3 Days"),

          const SizedBox(height: 20),

          const Text(
            "Quest Overview",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          if (quest == null)
            const Text("No quests yet")
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(quest.title),

                    const SizedBox(height: 10),

                    LinearProgressIndicator(
                      value: quest.goal == 0 ? 0 : quest.progress / quest.goal,
                    ),

                    const SizedBox(height: 10),

                    Text("${quest.progress} / ${quest.goal}"),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
