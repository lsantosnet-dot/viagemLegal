import 'package:hive_flutter/hive_flutter.dart';
import '../models/player.dart';

/// Ponto único de inicialização e acesso ao armazenamento local (Hive).
/// Nenhuma chamada de rede é feita em nenhum momento — tudo fica no
/// dispositivo, garantindo funcionamento 100% offline.
class StorageService {
  StorageService._();

  static const playersBoxName = 'players';
  static const settingsBoxName = 'settings';

  static late Box<Player> playersBox;
  static late Box settingsBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PlayerAdapter());
    playersBox = await Hive.openBox<Player>(playersBoxName);
    settingsBox = await Hive.openBox(settingsBoxName);
  }
}
