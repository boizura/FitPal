import 'package:flutter/material.dart';
import 'package:fitpal/database_helper.dart';
import 'exercise_library_screen.dart';
import 'progress_tracker_screen.dart';
import 'quest_screen.dart';
import 'settings_screens.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> quests = [];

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
      child: TabNavigation(quests: quests, refreshQuests: loadQuests),
    );
  }
}

class TabNavigation extends StatelessWidget {
  final List<Map<String, dynamic>> quests;
  final Function refreshQuests;

  const TabNavigation({
    super.key,
    required this.quests,
    required this.refreshQuests,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FitDuo Dashboard'),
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
          QuestScreen(
            onUpdate: () async {
              await refreshQuests();
            },
          ),
          const ExerciseLibraryScreen(),
          const ProgressTrackerScreen(),
          const SettingsScreen(),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final List<Map<String, dynamic>> quests;

  const HomeTab({super.key, required this.quests});

  Widget buildButton(BuildContext context, String title, Widget screen) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
      child: Text(title),
    );
  }

  Widget buildQuestOverview(BuildContext context) {
    if (quests.isEmpty) {
      return const Text("No quests yet. Create one!");
    }

    final quest = quests.first;

    int progress = quest['progress'];
    int goal = quest['goal'];
    double percent = goal == 0 ? 0 : progress / goal;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Quest Progress",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(quest['title'], style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 10),

            Text("$progress / $goal completed"),

            const SizedBox(height: 10),

            LinearProgressIndicator(value: percent, minHeight: 8),

            const SizedBox(height: 10),

            if (progress == goal) const Text("🎉 Completed!"),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  DefaultTabController.of(context).animateTo(1);
                },
                child: const Text("View Quest →"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "🔥 Workout Streak",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text("3 Days", style: TextStyle(fontSize: 18)),

          const SizedBox(height: 20),

          buildQuestOverview(context),

          const SizedBox(height: 20),

          const Text(
            "Quick Actions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          buildButton(
            context,
            'Add New Quest',
            const QuestScreen(onUpdate: null),
          ),
          buildButton(
            context,
            'Progress Tracker',
            const ProgressTrackerScreen(),
          ),
        ],
      ),
    );
  }
}
