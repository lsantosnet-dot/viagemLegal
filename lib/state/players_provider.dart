import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/player.dart';
import '../services/storage_service.dart';
import '../services/trivia_progress_service.dart';

const _uuid = Uuid();

/// Fonte única de verdade para o elenco de jogadores e suas pontuações.
/// Cada mutação é imediatamente persistida no Hive, então o placar
/// sobrevive ao fechamento do app.
class PlayersProvider extends ChangeNotifier {
  List<Player> get players => StorageService.playersBox.values.toList()
    ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

  List<Player> get playersByScore => StorageService.playersBox.values.toList()
    ..sort((a, b) => b.totalScore.compareTo(a.totalScore));

  bool get hasPlayers => StorageService.playersBox.isNotEmpty;

  Player addPlayer(String name, Color color) {
    final player = Player(
      id: _uuid.v4(),
      name: name.trim(),
      colorValue: color.toARGB32(),
    );
    StorageService.playersBox.put(player.id, player);
    notifyListeners();
    return player;
  }

  void renamePlayer(Player player, String newName) {
    player.name = newName.trim();
    player.save();
    notifyListeners();
  }

  void recolorPlayer(Player player, Color color) {
    player.colorValue = color.toARGB32();
    player.save();
    notifyListeners();
  }

  void removePlayer(Player player) {
    player.delete();
    notifyListeners();
  }

  /// Registra o resultado de uma resposta/rodada para [player] e persiste.
  void registerRoundResult(
    Player player, {
    required int scoreDelta,
    bool? correct,
    bool isTrivia = false,
  }) {
    player.addScore(scoreDelta);
    if (correct != null) {
      player.registerAnswer(correct: correct);
      if (isTrivia && correct) player.triviaCorrect += 1;
    }
    player.save();
    notifyListeners();
  }

  void registerGameCompleted(Player player, {CompletedGame? game}) {
    player.gamesCompleted += 1;
    switch (game) {
      case CompletedGame.guessing:
        player.guessingCompleted += 1;
      case CompletedGame.stories:
        player.storiesCompleted += 1;
      case null:
        break;
    }
    player.save();
    notifyListeners();
  }

  void resetTripScores() {
    for (final p in players) {
      p.totalScore = 0;
      p.currentStreak = 0;
      p.bestStreak = 0;
      p.gamesCompleted = 0;
      p.triviaCorrect = 0;
      p.guessingCompleted = 0;
      p.storiesCompleted = 0;
      p.save();
    }
    TriviaProgressService.reset();
    notifyListeners();
  }

  /// Remove todos os jogadores cadastrados (nomes, cores e pontuações).
  void clearAllPlayers() {
    StorageService.playersBox.clear();
    notifyListeners();
  }
}
