import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/quest.dart';
import '../models/exercise.dart';
import '../models/workout.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'fitduo.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE quests(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            goal INTEGER,
            progress INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE exercises(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            muscle TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE workouts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            duration INTEGER
          )
        ''');
      },
    );
  }

  // ================= Quests ===================
  static Future<int> insertQuest(Quest quest) async {
    final db = await database;
    return await db.insert('quests', quest.toMap());
  }

  static Future<List<Quest>> getQuests() async {
    final db = await database;
    final maps = await db.query('quests');

    return maps.map((map) => Quest.fromMap(map)).toList();
  }

  // ================= Exercises =======================
  static Future<List<Exercise>> getExercises() async {
    final db = await database;
    final maps = await db.query('exercises');

    return maps.map((map) => Exercise.fromMap(map)).toList();
  }

  static Future<void> seedExercises() async {
    final db = await database;
    final existing = await db.query('exercises');

    if (existing.isNotEmpty) return;

    List<Exercise> exercises = [
      Exercise(name: "Bench Press", muscle: "Chest"),
      Exercise(name: "Squat", muscle: "Legs"),
      Exercise(name: "Deadlift", muscle: "Back"),
      Exercise(name: "Bicep Curl", muscle: "Arms"),
      Exercise(name: "Shoulder Press", muscle: "Shoulders"),
    ];

    for (var ex in exercises) {
      await db.insert('exercises', ex.toMap());
    }
  }

  // ==================== workouts ======================
  static Future<int> insertWorkout(Workout workout) async {
    final db = await database;
    return await db.insert('workouts', workout.toMap());
  }

  static Future<List<Workout>> getWorkouts() async {
    final db = await database;
    final maps =
        await db.query('workouts', orderBy: 'date DESC');

    return maps.map((map) => Workout.fromMap(map)).toList();
  }
}
