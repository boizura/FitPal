class Quest {
  final int? id;
  final String title;
  final int goal;
  final int progress;

  Quest({
    this.id,
    required this.title,
    required this.goal,
    required this.progress,
  });
  // Convert to Map (for SQL)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'goal': goal,
      'progress': progress,
    };
  }
  // Convert from Map (from SQL)
  factory Quest.fromMap(Map<String, dynamic> map) {
    return Quest(
      id: map['id'],
      title: map['title'],
      goal: map['goal'],
      progress: map['progress'],
    );
  }
}
