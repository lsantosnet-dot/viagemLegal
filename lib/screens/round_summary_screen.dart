import 'package:flutter/material.dart';
import '../models/player.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/player_avatar.dart';
import '../widgets/primary_button.dart';
import 'ranking_screen.dart';

/// Tela de encerramento de rodada, exibida ao final de qualquer
/// mini-jogo: mostra quanto cada jogador pontuou nesta rodada.
class RoundSummaryScreen extends StatelessWidget {
  const RoundSummaryScreen({
    super.key,
    required this.gameTitle,
    required this.roundScores,
    required this.players,
  });

  final String gameTitle;
  final Map<String, int> roundScores;
  final List<Player> players;

  @override
  Widget build(BuildContext context) {
    final sorted = [...players]
      ..sort((a, b) => (roundScores[b.id] ?? 0).compareTo(roundScores[a.id] ?? 0));

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 12),
              const Icon(Icons.celebration_rounded, color: AppColors.orange, size: 56),
              const SizedBox(height: 16),
              Text('Rodada concluída!', style: AppTextStyles.h1, textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text(gameTitle, style: AppTextStyles.body, textAlign: TextAlign.center),
              const SizedBox(height: 28),
              Expanded(
                child: ListView.separated(
                  itemCount: sorted.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final player = sorted[i];
                    final gained = roundScores[player.id] ?? 0;
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.cardLight,
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        boxShadow: AppShadows.card,
                      ),
                      child: Row(
                        children: [
                          Text('${i + 1}º', style: AppTextStyles.h3),
                          const SizedBox(width: 12),
                          PlayerAvatar(player: player, size: 40, showBorder: false),
                          const SizedBox(width: 12),
                          Expanded(child: Text(player.name, style: AppTextStyles.cardTitle)),
                          Text('+$gained pts', style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.green, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Ver ranking da viagem',
                onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const RankingScreen()),
                  (route) => route.isFirst,
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: Text('Voltar ao início', style: AppTextStyles.link),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
