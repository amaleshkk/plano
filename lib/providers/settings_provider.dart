import 'package:material_ui/material_ui.dart';

class SettingsProvider extends ChangeNotifier {
  double _fontScale = 1.0;

  double get fontScale => _fontScale;

  void updateFontScale(double value) {
    _fontScale = value;
    notifyListeners();
  }
}
