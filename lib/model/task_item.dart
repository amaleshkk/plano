class TaskItem {
  final int? id;
  final int? categoryId;
  final String title;
  late bool isCompleted;

  TaskItem({
    this.id,
    this.categoryId,
    required this.title,
    this.isCompleted = false,
  });

  void toggleDone() {
    isCompleted = !isCompleted;
  }

  TaskItem copyWith({int? id, String? title, bool? isCompleted}) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'title': title,
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  factory TaskItem.fromMap(Map<String, dynamic> map) {
    return TaskItem(
      id: map['id'],
      categoryId: map['category_id'],
      title: map['title'],
      isCompleted: map['is_completed'] == 1,
    );
  }
}
