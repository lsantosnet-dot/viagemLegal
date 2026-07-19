import 'package:flutter/material.dart';
import '../models/player.dart';
import '../theme/app_colors.dart';

class PlayerAvatar extends StatelessWidget {
  const PlayerAvatar({
    super.key,
    required this.player,
    this.size = 44,
    this.borderColor,
    this.showBorder = true,
  });

  final Player player;
  final double size;
  final Color? borderColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final color = Color(player.colorValue);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(color: borderColor ?? AppColors.cream, width: 3)
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        player.initial,
        style: TextStyle(
          fontFamily: 'Nunito',
          fontWeight: FontWeight.w800,
          fontSize: size * 0.4,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// Pilha de avatares sobrepostos (usada na Home e na barra de jogadores).
class OverlappingAvatars extends StatelessWidget {
  const OverlappingAvatars({
    super.key,
    required this.players,
    this.size = 44,
    this.overlap = 14,
    this.borderColor,
  });

  final List<Player> players;
  final double size;
  final double overlap;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    if (players.isEmpty) return const SizedBox.shrink();
    final width = size + (players.length - 1) * (size - overlap);
    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        children: [
          for (var i = 0; i < players.length; i++)
            Positioned(
              left: i * (size - overlap),
              child: PlayerAvatar(
                player: players[i],
                size: size,
                borderColor: borderColor,
              ),
            ),
        ],
      ),
    );
  }
}
