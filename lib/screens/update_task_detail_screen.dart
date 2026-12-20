import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:plano/model/task_item.dart';
import 'package:plano/providers/task_provider.dart';

class UpdateTaskDetailScreen extends StatefulWidget {
  const UpdateTaskDetailScreen({super.key, required this.task});

  final TaskItem task;

  @override
  State<UpdateTaskDetailScreen> createState() => _UpdateTaskDetailScreen();
}

class _UpdateTaskDetailScreen extends State<UpdateTaskDetailScreen> {
  final TextEditingController taskNameController = TextEditingController();

  @override
  void dispose() {
    taskNameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    taskNameController.text = widget.task.title;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.0),
            topRight: Radius.circular(30.0),
          ),
        ),
        height: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Edit Task',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 35.0,
                fontWeight: .bold,
                color: Color(0xFF464B71),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                controller: taskNameController,
                decoration: InputDecoration(
                  hintText: 'Enter task name..',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: Color(0xFF464B71)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(color: Color(0xFF464B71)),
                  ),
                ),
                keyboardType: TextInputType.text,
              ),
            ),
            const SizedBox(height: 8.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12.0),
                  ),
                  minimumSize: const Size(200.0, 50.0),
                ),
                onPressed: () {
                  final taskName = taskNameController.text.trim();
                  if (taskName.isEmpty) return;
                  Provider.of<TaskProvider>(
                    context,
                    listen: false,
                  ).updateTask(widget.task, taskName);
                  taskNameController.clear();
                  Navigator.of(context).pop();
                },
                child: const Text('Update', style: TextStyle(fontSize: 20.0)),
              ),
            ),
            const SizedBox(height: 8.0),
          ],
        ),
      ),
    );
  }
}
