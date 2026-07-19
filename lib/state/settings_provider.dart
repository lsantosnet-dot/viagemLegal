import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Preferências gerais do app: modo escuro e "modo motorista"
/// (interação mínima — textos maiores, menos toques, foco em áudio).
class SettingsProvider extends ChangeNotifier {
  SettingsProvider() {
    final box = StorageService.settingsBox;
    _darkMode = box.get('dark_mode', defaultValue: false) as bool;
    _driverMode = box.get('driver_mode', defaultValue: false) as bool;
    _narratorEnabled = box.get('narrator_enabled', defaultValue: true) as bool;
  }

  late bool _darkMode;
  late bool _driverMode;
  late bool _narratorEnabled;

  bool get darkMode => _darkMode;
  bool get driverMode => _driverMode;
  bool get narratorEnabled => _narratorEnabled;

  void toggleDarkMode(bool value) {
    _darkMode = value;
    StorageService.settingsBox.put('dark_mode', value);
    notifyListeners();
  }

  void toggleDriverMode(bool value) {
    _driverMode = value;
    StorageService.settingsBox.put('driver_mode', value);
    notifyListeners();
  }

  void toggleNarrator(bool value) {
    _narratorEnabled = value;
    StorageService.settingsBox.put('narrator_enabled', value);
    notifyListeners();
  }
}
