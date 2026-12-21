import 'package:material_ui/material_ui.dart';
import 'package:plano/providers/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:plano/providers/task_provider.dart';
import 'package:plano/screens/tasks_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final settings = SettingsProvider();
  await settings.load();

  runApp( Plano(settings: settings,));
}

class Plano extends StatelessWidget {
  const Plano({super.key, required this.settings});

  final SettingsProvider settings;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<TaskProvider>(
          create: (context) => TaskProvider()..loadTasks(),
        ),
        ChangeNotifierProvider<SettingsProvider>.value(value: settings),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            theme: ThemeData.dark().copyWith(
              splashFactory: NoSplash.splashFactory,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              textTheme: ThemeData.dark().textTheme.apply(
                fontFamily: settings.fontFamily,
              ),
            ),
            home: TasksScreen(),
          );
        },
      ),
    );
  }
}
