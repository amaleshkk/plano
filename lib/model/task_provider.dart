import 'package:flutter/widgets.dart';
import 'package:taskora/database/db_helper.dart';
import 'package:taskora/model/task_category.dart';
import 'package:taskora/model/task_item.dart';

class TaskProvider with ChangeNotifier {
  final List<TaskCategory> _category = [];
  final _dbHelper = DbHelper.instance;

  int get taskCount {
    return _category.length;
  }

  List<TaskCategory> get tasks {
    return _category;
  }

  Future<void> loadTasks() async {
    final categories = await _dbHelper.getAllCategories();
    _category
      ..clear()
      ..addAll(categories);
    notifyListeners();
  }

  Future<void> addCategory(String title) async {
    await _dbHelper.insertCategory(TaskCategory(title: title));
    loadTasks();
  }

  Future<void> updateCategory(TaskCategory t) async {
    await _dbHelper.updateCategory(TaskCategory(id: t.id, title: t.title, tasks: t.tasks));
    loadTasks();
  }

  Future<void> deleteCategory(int id) async {
    await _dbHelper.deleteCategory(id);
    loadTasks();
  }

  Future<void> addTask(int categoryId, String title) async {
    await _dbHelper.insertTask(TaskItem(categoryId: categoryId, title: title));
    loadTasks();
  }

  Future<void> toggleTask(TaskItem task) async {
    await _dbHelper.updateTask(task.copyWith(isCompleted: !task.isCompleted));
    loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await _dbHelper.deleteTask(id);
    loadTasks();
  }
}
