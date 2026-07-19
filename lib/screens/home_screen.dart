import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/trivia_progress_service.dart';
import '../state/players_provider.dart';
import '../state/trip_timer_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/player_avatar.dart';
import '../widgets/primary_button.dart';
import 'players_screen.dart';
import 'game_menu_screen.dart';
import '../widgets/road_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final playersProvider = context.watch<PlayersProvider>();
    final players = playersProvider.players;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const RoadBanner(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                child: Column(
                  children: [
                    Text('viagemLegal', style: AppTextStyles.logo, textAlign: TextAlign.center),
                    const SizedBox(height: 10),
                    Text(
                      'Sua viagem começa aqui',
                      style: AppTextStyles.body,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),
                    if (players.isNotEmpty) ...[
                      OverlappingAvatars(players: players, borderColor: AppColors.cream),
                      const SizedBox(height: 14),
                      Text(
                        _playersLine(players.map((p) => p.name).toList()),
                        style: AppTextStyles.body,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),
                    ] else ...[
                      Text(
                        'Cadastre a família antes de partir',
                        style: AppTextStyles.body,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),
                    ],
                    PrimaryButton(
                      label: 'Começar viagem',
                      onPressed: players.isEmpty
                          ? null
                          : () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const GameMenuScreen()),
                              ),
                    ),
                    const SizedBox(height: 18),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const PlayersScreen()),
                      ),
                      child: Text('Cadastrar jogadores', style: AppTextStyles.link),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '100% offline · sem internet necessária',
                      style: AppTextStyles.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    if (players.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      GestureDetector(
                        onTap: () => _confirmClearTrip(context),
                        child: Text(
                          'Limpar viagem',
                          style: AppTextStyles.bodySmall.copyWith(
                            decoration: TextDecoration.underline,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmClearTrip(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.cardLight,
        title: const Text('Limpar viagem?', style: AppTextStyles.h3),
        content: const Text(
          'Isso apaga os jogadores cadastrados, pontuações, ranking, conquistas, o cronômetro da viagem e as perguntas já sorteadas. O banco de perguntas continua intacto. Essa ação não pode ser desfeita.',
          style: AppTextStyles.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              context.read<PlayersProvider>().clearAllPlayers();
              context.read<TripTimerProvider>().resetToDefault();
              TriviaProgressService.reset();
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Limpar viagem',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  String _playersLine(List<String> names) {
    if (names.isEmpty) return '';
    if (names.length == 1) return '${names.first} pronto(a) pra jogar';
    final last = names.last;
    final rest = names.sublist(0, names.length - 1).join(', ');
    return '$rest e $last prontos pra jogar';
  }
}
