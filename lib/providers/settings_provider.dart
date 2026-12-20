import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  String _fontFamily = "Delius";

  String get fontFamily => _fontFamily;

  Future<void> updateFontFamily(String value) async {
    _fontFamily = value;
    notifyListeners();
    (await SharedPreferences.getInstance()).setString('fontFamily', value);
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _fontFamily = prefs.getString('fontFamily') ?? _fontFamily;
    notifyListeners();
  }
}
