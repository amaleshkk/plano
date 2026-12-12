import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:taskora/model/task_category.dart';
import 'package:taskora/model/task_item.dart';

class DbHelper {
  DbHelper._internal();
  static final DbHelper instance = DbHelper._internal();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final path = join(await getDatabasesPath(), 'taskora.db');

    return openDatabase(
      path,
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE categories (
            id INTEGER PRIMARY KEY NOT NULL,
            title TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE tasks (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          category_id INTEGER NOT NULL,
          title TEXT NOT NULL,
          is_completed INTEGER NOT NULL DEFAULT 0,
          FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
          )
        ''');
      },
    );
  }

  // ---------- Categories ----------
  Future<int> insertCategory(TaskCategory c) async {
    final db = await database;
    return db.insert('categories', c.toMap()..remove('id'));
  }

  Future<void> updateCategory(TaskCategory c) async {
    final db = await database;
    await db.update('categories', c.toMap(), where: 'id = ?', whereArgs: [c.id]);
  }

  Future<void> deleteCategory(int id) async {
    final db = await database;
    await db.delete('categories', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Tasks ----------
  Future<int> insertTask(TaskItem t) async {
    final db = await database;
    return db.insert('tasks', t.toMap()..remove('id'));
  }

  Future<void> updateTask(TaskItem t) async {
    final db = await database;
    await db.update('tasks', t.toMap(), where: 'id = ?', whereArgs: [t.id]);
  }

  Future<void> deleteTask(int id) async {
    final db = await database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- Load everything ----------
  Future<List<TaskCategory>> getAllCategories() async {
    final db = await database;
    final catRows = await db.query('categories');
    final taskRows = await db.query('tasks');

    final allTasks = taskRows.map(TaskItem.fromMap).toList();

    return catRows.map((row) {
      final id = row['id'] as int;
      final tasks = allTasks.where((t) => t.categoryId == id).toList();
      return TaskCategory.fromMap(row, tasks: tasks);
    }).toList();
  }
}
