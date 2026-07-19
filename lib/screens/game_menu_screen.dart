import 'package:flutter/material.dart';
import '../data/trivia_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/trip_timer_card.dart';
import 'settings_screen.dart';
import 'trivia_screen.dart';
import 'guessing_screen.dart';
import 'quick_challenges_screen.dart';
import 'crazy_stories_screen.dart';
import 'ranking_screen.dart';

class GameMenuScreen extends StatelessWidget {
  const GameMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Escolha um jogo', style: AppTextStyles.h1),
                      const SizedBox(height: 6),
                      Text('Toda a diversão, direto do carro', style: AppTextStyles.body),
                    ],
                  ),
                ),
                _SettingsButton(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const TripTimerCard(),
            const SizedBox(height: 22),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.92,
              children: [
                _GameTile(
                  title: 'Trivia Familiar',
                  subtitle: '${triviaQuestions.length} perguntas',
                  color: AppColors.orange,
                  icon: Icons.quiz_rounded,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const TriviaScreen()),
                  ),
                ),
                _GameTile(
                  title: 'Adivinhações',
                  subtitle: 'Quem sou eu?',
                  color: AppColors.green,
                  icon: Icons.psychology_alt_rounded,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const GuessingScreen()),
                  ),
                ),
                _GameTile(
                  title: 'Desafios Rápidos',
                  subtitle: 'Contra o tempo',
                  color: AppColors.yellow,
                  icon: Icons.bolt_rounded,
                  darkText: true,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const QuickChallengesScreen()),
                  ),
                ),
                _GameTile(
                  title: 'Histórias Malucas',
                  subtitle: 'Sorteio maluco',
                  color: AppColors.purple,
                  icon: Icons.auto_stories_rounded,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CrazyStoriesScreen()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Center(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const RankingScreen()),
                ),
                child: Text('Ver ranking da viagem →', style: AppTextStyles.link),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(color: Color.fromRGBO(43, 32, 22, 0.06), blurRadius: 8, offset: Offset(0, 2)),
          ],
        ),
        child: const Icon(Icons.settings_outlined, color: AppColors.textPrimary),
      ),
    );
  }
}

class _GameTile extends StatelessWidget {
  const _GameTile({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.onTap,
    this.darkText = false,
  });

  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;
  final bool darkText;

  @override
  Widget build(BuildContext context) {
    final textColor = darkText ? AppColors.textPrimary : Colors.white;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(color: Color.fromRGBO(43, 32, 22, 0.06), blurRadius: 8, offset: Offset(0, 2)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: darkText ? 0.35 : 0.25),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: textColor, size: 24),
              ),
              const Spacer(),
              Text(title, style: AppTextStyles.h3.copyWith(color: textColor)),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                  color: textColor.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
