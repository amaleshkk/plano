import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:taskora/model/task_category.dart';
import 'package:taskora/model/task_provider.dart';
import 'package:taskora/screens/tasks_screen.dart';

void main() {
  runApp(const Taskora());
}

class Taskora extends StatelessWidget {
  const Taskora({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TaskProvider>(
      create: (context) => TaskProvider()..loadTasks(),
      child: MaterialApp(
        theme: ThemeData.dark().copyWith(
          splashFactory: NoSplash.splashFactory,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Delius'),
        ),
        home: TasksScreen(),
      ),
    );
  }
}
