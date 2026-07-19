import 'package:flutter/material.dart';
import 'player.dart';

/// Definição estática de uma conquista. O estado (desbloqueada ou não)
/// vive em [Player.unlockedAchievements], então este objeto não precisa
/// de persistência própria.
class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final String description;
  final Color color;

  /// Função que recebe o jogador e devolve true se a conquista deve
  /// estar desbloqueada com base nas estatísticas acumuladas dele.
  final bool Function(Player player) isUnlocked;
}
