import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/quest.dart';

class QuestScreen extends StatefulWidget {
  final Future<void> Function()? onUpdate;

  const QuestScreen({super.key, this.onUpdate});

  @override
  State<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends State<QuestScreen> {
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

  //  Add Quest
  void showAddQuestDialog() {
    final titleController = TextEditingController();
    final goalController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("New Quest"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: goalController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Goal"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              int? goal = int.tryParse(goalController.text);

              if (titleController.text.isEmpty || goal == null) return;

              await DBHelper.insertQuest(
                Quest(
                  title: titleController.text,
                  goal: goal,
                  progress: 0,
                ),
              );

              await widget.onUpdate?.call();

              Navigator.pop(context);
              loadQuests();
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  // Increment progress
  Future<void> incrementProgress(Quest quest) async {
    int newProgress = quest.progress + 1;

    await DBHelper.database.then((db) {
      db.update(
        'quests',
        {'progress': newProgress},
        where: 'id = ?',
        whereArgs: [quest.id],
      );
    });

    await widget.onUpdate?.call();
    loadQuests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: quests.isEmpty
          ? const Center(child: Text("No quests yet"))
          : ListView.builder(
              itemCount: quests.length,
              itemBuilder: (context, index) {
                final quest = quests[index];

                double percent =
                    quest.goal == 0 ? 0 : quest.progress / quest.goal;

                return Card(
                  child: ListTile(
                    title: Text(quest.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${quest.progress} / ${quest.goal}"),
                        LinearProgressIndicator(value: percent),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => incrementProgress(quest),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddQuestDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}