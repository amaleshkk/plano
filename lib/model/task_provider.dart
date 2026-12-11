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
    await _dbHelper.insertCategory(TaskCategory(title: title));
    await loadTasks();
  }

  Future<void> deleteCategory(int id) async {
    await _dbHelper.deleteCategory(id);
    await loadTasks();
  }

  Future<void> addTask(int categoryId, String title) async {
    await _dbHelper.insertTask(TaskItem(categoryId: categoryId, title: title));
    await loadTasks();
  }

  Future<void> toggleTask(TaskItem task) async {
    await _dbHelper.updateTask(task.copyWith(isCompleted: !task.isCompleted));
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await _dbHelper.deleteTask(id);
    await loadTasks();
  }
}
