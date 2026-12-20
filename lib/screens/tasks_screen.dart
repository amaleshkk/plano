import 'package:material_ui/material_ui.dart';
import 'package:plano/constants/app_strings.dart';
import 'package:plano/screens/settings_screen.dart';
import 'package:plano/utils/app_snackbar.dart';
import 'package:provider/provider.dart';
import 'package:plano/providers/task_provider.dart';
import 'package:plano/screens/add_task_name_screen.dart';
import 'package:plano/screens/task_detail_screen.dart';
import 'package:plano/screens/update_task_name_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    final categories = context.watch<TaskProvider>().tasks;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF000000),
          centerTitle: true,
          title: Text(
            'My tasks',
            style: TextStyle(fontFamily: 'Delius', fontSize: 30.0),
          ),
          actions: [
            IconButton(
              tooltip: 'Settings',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
              icon: Icon(
                Icons.settings_outlined,
                size: 28.0,
                color: Color(0xFF464B71),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsetsGeometry.fromLTRB(0.0, 5.0, 0.0, 0.0),
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: InkWell(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF004D61),
                      borderRadius: BorderRadius.circular(14.0),
                    ),
                    child: ListTile(
                      title: Text(
                        categories[index].title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.0,
                        ),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  ),
                  onTap: () {
                    final category = categories[index];
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            TaskDetailScreen(taskCategory: category),
                      ),
                    );
                  },
                  onDoubleTap: () {
                    // edit task screen
                    final category = categories[index];
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) => SingleChildScrollView(
                        child: Container(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                          ),
                          child: UpdateTaskNameScreen(taskCategory: category),
                        ),
                      ),
                    );
                  },
                  onLongPress: () {
                    // delete task
                    final id = categories[index].id;
                    if (id == null) return;
                    context.read<TaskProvider>().deleteCategory(id);
                    AppSnackbar.success(context, AppStrings.taskNameDeleted);
                  },
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 6.0);
            },
            itemCount: categories.length,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF464B71),
          shape: CircleBorder(),
          onPressed: () {
            // new task name adding screen
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) => SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: AddTaskScreen(),
                ),
              ),
            );
          },
          child: Icon(Icons.add, size: 35.0),
        ),
      ),
    );
  }
}
