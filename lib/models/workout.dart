class Workout {
  final int? id;
  final String name;
  final String date;

  Workout({
    this.id,
    required this.name,
    required this.date,
  });

  // Convert to Map (for SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'date': date,
    };
  }

  // Convert from Map (from SQLite)
  factory Workout.fromMap(Map<String, dynamic> map) {
    return Workout(
      id: map['id'],
      name: map['name'],
      date: map['date'],
    );
  }
}
