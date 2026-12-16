import 'package:material_ui/material_ui.dart';

class AppSnackbar {
  AppSnackbar._();

  static void show(
    BuildContext context, {
    required String message,
    Color? backgroundColor,
    Color? foregroundColor,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          duration: duration,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  static void success(BuildContext context, String message) {
    show(context, message: message, backgroundColor: Colors.green.shade700);
  }

  static void error(BuildContext context, String message) {
    show(context, message: message, backgroundColor: Colors.red.shade700);
  }
}
