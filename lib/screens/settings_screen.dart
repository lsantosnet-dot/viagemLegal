import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/players_provider.dart';
import '../state/settings_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Configurações', style: AppTextStyles.h3)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _SettingsSwitch(
            title: 'Modo escuro',
            subtitle: 'Telas com fundo escuro, ideal à noite',
            value: settings.darkMode,
            onChanged: settings.toggleDarkMode,
          ),
          const SizedBox(height: 12),
          _SettingsSwitch(
            title: 'Modo motorista',
            subtitle: 'Interação mínima — textos maiores, menos toques',
            value: settings.driverMode,
            onChanged: settings.toggleDriverMode,
          ),
          const SizedBox(height: 12),
          _SettingsSwitch(
            title: 'Narrador (texto para fala)',
            subtitle: 'Lê perguntas e histórias em voz alta',
            value: settings.narratorEnabled,
            onChanged: settings.toggleNarrator,
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.cardLight,
              borderRadius: BorderRadius.circular(AppRadii.card),
              boxShadow: AppShadows.card,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Zerar pontuação da viagem', style: AppTextStyles.cardTitle),
                const SizedBox(height: 6),
                const Text(
                  'Zera pontos, sequências e conquistas de progresso de todos os jogadores.',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 14),
                OutlinedButton(
                  onPressed: () => _confirmReset(context),
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text('Zerar pontuação'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmReset(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Zerar pontuação?'),
        content: const Text('Essa ação não pode ser desfeita.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              context.read<PlayersProvider>().resetTripScores();
              Navigator.pop(dialogContext);
            },
            child: const Text('Zerar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _SettingsSwitch extends StatelessWidget {
  const _SettingsSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppRadii.card),
        boxShadow: AppShadows.card,
      ),
      child: SwitchListTile(
        contentPadding: EdgeInsets.zero,
        activeThumbColor: AppColors.orange,
        title: Text(title, style: AppTextStyles.cardTitle.copyWith(fontSize: 16)),
        subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
