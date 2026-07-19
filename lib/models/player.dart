import 'package:hive/hive.dart';

/// Mini-jogos cujas conquistas exigem contagem própria (além do total
/// genérico em [Player.gamesCompleted]).
enum CompletedGame { guessing, stories }

/// Perfil de um jogador da família. Persistido localmente via Hive
/// para que nome, cor e pontuação sobrevivam ao fechamento do app.
class Player extends HiveObject {
  Player({
    required this.id,
    required this.name,
    required this.colorValue,
    this.totalScore = 0,
    DateTime? createdAt,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.gamesCompleted = 0,
    this.triviaCorrect = 0,
    this.guessingCompleted = 0,
    this.storiesCompleted = 0,
  }) : createdAt = createdAt ?? DateTime.now();

  String id;
  String name;
  int colorValue;
  int totalScore;
  DateTime createdAt;

  /// Sequência atual de respostas corretas (para conquistas de sequência).
  int currentStreak;
  int bestStreak;

  /// Número de mini-jogos completados por este jogador (qualquer tipo).
  int gamesCompleted;

  /// Total de respostas certas na Trivia (para "Rei do Trivia").
  int triviaCorrect;

  /// Rodadas de Adivinhações completadas (para "Mestre Adivinho").
  int guessingCompleted;

  /// Rodadas de Histórias Malucas completadas (para "Contador de Histórias").
  int storiesCompleted;

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';

  void addScore(int points) {
    totalScore += points;
    if (totalScore < 0) totalScore = 0;
  }

  void registerAnswer({required bool correct}) {
    if (correct) {
      currentStreak += 1;
      if (currentStreak > bestStreak) bestStreak = currentStreak;
    } else {
      currentStreak = 0;
    }
  }
}

class PlayerAdapter extends TypeAdapter<Player> {
  @override
  final int typeId = 0;

  @override
  Player read(BinaryReader reader) {
    final numFields = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < numFields; i++) reader.readByte(): reader.read(),
    };
    return Player(
      id: fields[0] as String,
      name: fields[1] as String,
      colorValue: fields[2] as int,
      totalScore: fields[3] as int,
      createdAt: fields[4] as DateTime,
      currentStreak: fields[5] as int? ?? 0,
      bestStreak: fields[6] as int? ?? 0,
      gamesCompleted: fields[7] as int? ?? 0,
      triviaCorrect: fields[8] as int? ?? 0,
      guessingCompleted: fields[9] as int? ?? 0,
      storiesCompleted: fields[10] as int? ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, Player obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.colorValue)
      ..writeByte(3)
      ..write(obj.totalScore)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.currentStreak)
      ..writeByte(6)
      ..write(obj.bestStreak)
      ..writeByte(7)
      ..write(obj.gamesCompleted)
      ..writeByte(8)
      ..write(obj.triviaCorrect)
      ..writeByte(9)
      ..write(obj.guessingCompleted)
      ..writeByte(10)
      ..write(obj.storiesCompleted);
  }
}
