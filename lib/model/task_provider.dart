import 'dart:collection';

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

  UnmodifiableListView<TaskCategory> get tasks {
    return UnmodifiableListView(_category);
  }

  Future<void> loadTasks() async {
    final categories = await _dbHelper.getAllCategories();
    _category
      ..clear()
      ..addAll(categories);
    notifyListeners();
  }

  Future<void> addCategory(String title) async {
    final pending = TaskCategory(title: title);
    _category.add(pending);
    notifyListeners();

    await _dbHelper.insertCategory(TaskCategory(title: title));
    loadTasks();
  }

  Future<void> updateCategory(TaskCategory t) async {
    final index = _category.indexWhere((c) => c.id == t.id);
    if (t.id == null || index == -1) return;

    final updated = TaskCategory(id: t.id, title: t.title, tasks: t.tasks);
    _category[index] = updated;
    notifyListeners();

    await _dbHelper.updateCategory(updated);
  }

  Future<void> deleteCategory(int id) async {
    _category.removeWhere((c) => c.id == id);
    notifyListeners();

    await _dbHelper.deleteCategory(id);
  }

  Future<void> addTask(int categoryId, String title) async {
    final category = _category.firstWhere((c) => c.id == categoryId);
    final pending = TaskItem(categoryId: categoryId, title: title);
    category.tasks.add(pending);
    notifyListeners();

    await _dbHelper.insertTask(pending);
  }

  Future<void> toggleTask(TaskItem task) async {
    await _dbHelper.updateTask(task.copyWith(isCompleted: !task.isCompleted));
    loadTasks();
  }

  Future<void> updateTask(TaskItem task, String newTitle) async {
    if (task.id == null) return;

    final category = _category.firstWhere((c) => c.id == task.categoryId);

    final index = category.tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;

    final updatedTask = category.tasks[index].copyWith(title: newTitle);

    category.tasks[index] = updatedTask;
    
    notifyListeners();

    await _dbHelper.updateTask(updatedTask);
  }

  Future<void> deleteTask(int id) async {
    for (final category in _category) {
      category.tasks.removeWhere((t) => t.id == id);
    }
    notifyListeners();

    await _dbHelper.deleteTask(id);
  }
}
