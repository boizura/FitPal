class Exercise {
  final int? id;
  final String name;
  final String muscle;

  Exercise({
    this.id,
    required this.name,
    required this.muscle,
  });

  // Convert to Map (for SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'muscle': muscle,
    };
  }
  // Convert from Map (from SQLite)
  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      id: map['id'],
      name: map['name'],
      muscle: map['muscle'],
    );
  }
}
