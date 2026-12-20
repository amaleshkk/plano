import 'package:material_ui/material_ui.dart';
import 'package:plano/providers/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:plano/providers/task_provider.dart';
import 'package:plano/screens/tasks_screen.dart';

void main() {
  runApp(const Plano());
}

class Plano extends StatelessWidget {
  const Plano({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<TaskProvider>(
          create: (context) => TaskProvider()..loadTasks(),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (context) => SettingsProvider(),
        ),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            theme: ThemeData.dark().copyWith(
              splashFactory: NoSplash.splashFactory,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Delius',
              fontSizeFactor: settings.fontScale),
            ),
            home: TasksScreen(),
          );
        },
      ),
    );
  }
}
