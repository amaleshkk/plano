import 'package:taskora/model/task_item.dart';

class TaskCategory {
  final int? id;
  final String title;
  final List<TaskItem> tasks;

  TaskCategory({this.id, required this.title, List<TaskItem>? tasks})
    : tasks = tasks ?? [];

  TaskCategory copyWith({int? id, String? title, bool? isCompleted, List<TaskItem>? tasks}) {
    return TaskCategory(
      id: id ?? this.id,
      title: title ?? this.title,
      tasks: tasks ?? this.tasks,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title};
  }

  factory TaskCategory.fromMap(
    Map<String, dynamic> map, {
    List<TaskItem>? tasks,
  }) {
    return TaskCategory(id: map['id'], title: map['title'], tasks: tasks);
  }
}
