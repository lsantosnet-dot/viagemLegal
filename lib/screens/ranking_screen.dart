import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/achievements_data.dart';
import '../models/player.dart';
import '../state/players_provider.dart';
import '../state/trip_timer_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/achievement_medal.dart';
import '../widgets/player_avatar.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final players = context.watch<PlayersProvider>().playersByScore;
    final tripTimer = context.watch<TripTimerProvider>();
    final achievements = buildAchievements();
    final unlockedByAchievement = <String, List<Player>>{
      for (final a in achievements) a.id: [for (final p in players) if (a.isUnlocked(p)) p],
    };

    final durationHours = (tripTimer.durationSeconds / 3600).toStringAsFixed(0);

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: players.isEmpty
            ? const _EmptyRanking()
            : ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ranking da viagem', style: AppTextStyles.h1),
                        const SizedBox(height: 6),
                        Text('${tripTimer.label} — $durationHours horas de estrada', style: AppTextStyles.body),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  for (var i = 0; i < players.length; i++) ...[
                    _PlayerRankCard(position: i + 1, player: players[i]),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 24),
                  Text('Conquistas', style: AppTextStyles.h3),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    children: [
                      for (final achievement in achievements)
                        AchievementMedal(
                          achievement: achievement,
                          unlockedBy: unlockedByAchievement[achievement.id] ?? const [],
                        ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class _EmptyRanking extends StatelessWidget {
  const _EmptyRanking();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Text('Cadastre jogadores e jogue uma rodada para ver o ranking.',
            style: AppTextStyles.body, textAlign: TextAlign.center),
      ),
    );
  }
}

/// Card de uma posição no ranking. Usado para todos os jogadores, em
/// ordem de pontuação — sem tamanhos fixos, então empates e listas
/// pequenas ou grandes se ajustam naturalmente.
class _PlayerRankCard extends StatelessWidget {
  const _PlayerRankCard({required this.position, required this.player});

  final int position;
  final Player player;

  @override
  Widget build(BuildContext context) {
    final isLeader = position == 1;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppRadii.card),
        boxShadow: AppShadows.card,
        border: isLeader ? Border.all(color: AppColors.orange, width: 1.5) : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: isLeader
                ? const Icon(Icons.emoji_events_rounded, color: AppColors.orange, size: 22)
                : Text('$position', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 8),
          PlayerAvatar(player: player, size: 40, showBorder: false),
          const SizedBox(width: 14),
          Expanded(child: Text(player.name, style: AppTextStyles.cardTitle)),
          Text(
            '${player.totalScore} pts',
            style: AppTextStyles.bodySmall.copyWith(
              color: isLeader ? AppColors.orange : AppColors.textMuted,
              fontWeight: isLeader ? FontWeight.w800 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
