import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
    static Database? _database;

    static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
}

    static Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'fitduo.db');

    return await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {

        // 🏋️ Workout Table
        await db.execute('''
        CREATE TABLE workouts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            date TEXT
        )
        ''');

        // 💪 Exercise Table
        await db.execute('''
        CREATE TABLE exercises(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            muscle TEXT
            )
        ''');

        // 🎯 Quest Table
        await db.execute('''
            CREATE TABLE quests(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            goal INTEGER,
            progress INTEGER
            )
        ''');
    },
    );
}

    // ================= WORKOUT =================

static Future<int> insertWorkout(Map<String, dynamic> workout) async {
    final db = await database;
    return await db.insert('workouts', workout);
}

    static Future<List<Map<String, dynamic>>> getWorkouts() async {
    final db = await database;
    return await db.query('workouts', orderBy: 'id DESC');
}

    static Future<int> deleteWorkout(int id) async {
    final db = await database;
    return await db.delete('workouts', where: 'id = ?', whereArgs: [id]);
}

    // ================= QUEST =================

    static Future<int> insertQuest(Map<String, dynamic> quest) async {
    final db = await database;
    return await db.insert('quests', quest);
}

    static Future<List<Map<String, dynamic>>> getQuests() async {
    final db = await database;
    return await db.query('quests');
}

    static Future<int> updateQuest(int id, Map<String, dynamic> quest) async {
    final db = await database;
    return await db.update(
    'quests',
    quest,
    where: 'id = ?',
    whereArgs: [id],
    );
}

    static Future<int> deleteQuest(int id) async {
    final db = await database;
    return await db.delete('quests', where: 'id = ?', whereArgs: [id]);
    }
}
