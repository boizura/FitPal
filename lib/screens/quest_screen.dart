import 'package:flutter/material.dart';
import 'package:fitpal/database_helper.dart';

class QuestScreen extends StatefulWidget {
  final Future<void> Function()? onUpdate;
  const QuestScreen({super.key, this.onUpdate});

  @override
  State<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends State<QuestScreen> {
  List<Map<String, dynamic>> quests = [];

  @override
  void initState() {
    super.initState();
    loadQuests();
  }

  // load quests function
  Future<void> loadQuests() async {
    final data = await DBHelper.getQuests();
    setState(() {
      quests = data;
    });
  }

  // add increment function
  Future<void> incrementProgress(Map<String, dynamic> quest) async {
    int current = quest['progress'];
    int goal = quest['goal'];

    if (current >= goal) return; // stop at max

    await DBHelper.updateQuest(quest['id'], {
      'title': quest['title'],
      'goal': goal,
      'progress': current + 1,
    });

    loadQuests(); // refresh UI
  }

  void showAddQuestDialog() {
    TextEditingController titleController = TextEditingController();
    TextEditingController goalController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Create Quest"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Quest Title"),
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
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (titleController.text.isEmpty || goalController.text.isEmpty)
                  return;

                await DBHelper.insertQuest({
                  'title': titleController.text,
                  'goal': int.parse(goalController.text),
                  'progress': 0,
                });
                widget.onUpdate?.call();
                Navigator.pop(context);
                loadQuests();
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workout Quests")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Button to add new quest
            ElevatedButton.icon(
              onPressed: () {
                showAddQuestDialog();
              },
              icon: const Icon(Icons.add),
              label: const Text("Create New Quest"),
            ),
            const SizedBox(height: 16),

            // Quest list
            Expanded(
              child: quests.isEmpty
                  ? const Center(
                      child: Text(
                        "No quests yet. Create your first fitness quest!",
                      ),
                    )
                  : ListView.builder(
                      itemCount: quests.length,
                      itemBuilder: (context, index) {
                        final quest = quests[index];

                        final progress = quest['progress'];
                        final goal = quest['goal'];
                        final percent = goal == 0 ? 0.0 : progress / goal;

                        return Card(
                          child: ListTile(
                            title: Text(quest['title'].toString()),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                LinearProgressIndicator(value: percent),
                                const SizedBox(height: 5),
                                Text("Progress: $progress / $goal"),
                              ],
                            ),
                            onTap: (){
                              incrementProgress(quest);
                            },
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () async {
                                await DBHelper.deleteQuest(quest['id']);
                                loadQuests();
                              },
                            ),
                          ),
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
