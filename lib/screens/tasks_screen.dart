import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:taskora/model/task_provider.dart';
import 'package:taskora/screens/add_task_name_screen.dart';
import 'package:taskora/screens/task_detail_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  void addCategory(String taskTitle) {
    // setState(() {
    //   categories.add(TaskCategory(title: taskTitle));
    // });
    // _categories.add(TaskCategory(title: taskTitle));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF000000),
          centerTitle: true,
          title: Text(
            'My tasks',
            style: TextStyle(fontFamily: 'Delius', fontSize: 30.0),
          ),
        ),
        body: Padding(
          // padding: const EdgeInsets.all(8.0),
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
                        Provider.of<TaskProvider>(context).tasks[index].title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.0,
                        ),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => TaskDetailScreen(
                          taskCategory: Provider.of<TaskProvider>(context)
                              .tasks[index],
                        ),
                      ),
                    );
                  },
                  onDoubleTap: () {
                    // todo: add edit task
                  },
                  onLongPress: () {
                    // todo: add delete task
                  },
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 6.0);
            },
            itemCount: Provider.of<TaskProvider>(context).tasks.length,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF464B71),
          shape: CircleBorder(),
          onPressed: () {
            // todo: implement new task name adding screen
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) => SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: AddTaskScreen(onAddCategory: addCategory),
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
