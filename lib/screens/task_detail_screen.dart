import 'package:material_ui/material_ui.dart';
import 'package:plano/constants/app_strings.dart';
import 'package:plano/utils/app_snackbar.dart';
import 'package:provider/provider.dart';
import 'package:plano/model/task_category.dart';
import 'package:plano/providers/task_provider.dart';
import 'package:plano/screens/add_task_detail_screen.dart';
import 'package:plano/screens/update_task_detail_screen.dart';

class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({super.key, required this.taskCategory});

  final TaskCategory taskCategory;

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final category = context.watch<TaskProvider>().tasks.firstWhere(
      (c) => c.id == widget.taskCategory.id,
      orElse: () => widget.taskCategory,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(category.title, style: TextStyle(fontSize: 28.0)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Consumer<TaskProvider>(
          builder: (context, provider, child) {
            final current = provider.tasks.firstWhere(
              (c) => c.id == widget.taskCategory.id,
            );

            return ListView.separated(
              itemBuilder: (context, index) {
                final task = current.tasks[index];
                return Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 8.0),
                  child: InkWell(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: ListTile(
                        enableFeedback: false,
                        title: Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 20.0,
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationThickness: 2.0,
                          ),
                        ),
                        trailing: task.isCompleted
                            ? Icon(
                                Icons.check_circle,
                                size: 25.0,
                                color: Colors.green,
                              )
                            : Icon(
                                Icons.circle_outlined,
                                size: 25.0,
                                color: Colors.red,
                              ),
                      ),
                    ),
                    onTap: () {
                      // toggling task status
                      context.read<TaskProvider>().toggleTask(task);
                    },
                    onDoubleTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => SingleChildScrollView(
                          child: Container(
                            padding: EdgeInsets.only(
                              bottom: MediaQuery.of(context).viewInsets.bottom,
                            ),
                            child: UpdateTaskDetailScreen(task: task),
                          ),
                        ),
                      );
                    },
                    onLongPress: () {
                      // delete task
                      final id = task.id;
                      if (id == null) return;
                      context.read<TaskProvider>().deleteTask(id);
                      AppSnackbar.success(context, AppStrings.taskDeleted);
                    },
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 10.0);
              },
              itemCount: category.tasks.length,
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF004D61),
        shape: CircleBorder(),
        onPressed: () {
          // task name adding screen
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: AddTaskDetailScreen(categoryId: widget.taskCategory.id!),
              ),
            ),
          );
        },
        child: Icon(Icons.add, size: 35.0),
      ),
    );
  }
}
