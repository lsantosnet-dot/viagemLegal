import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/player.dart';
import '../state/players_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/player_avatar.dart';
import '../widgets/primary_button.dart';

class PlayersScreen extends StatefulWidget {
  const PlayersScreen({super.key});

  @override
  State<PlayersScreen> createState() => _PlayersScreenState();
}

class _PlayersScreenState extends State<PlayersScreen> {
  final _nameController = TextEditingController();
  Color _selectedColor = AppColors.orange;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _addPlayer() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    context.read<PlayersProvider>().addPlayer(name, _selectedColor);
    _nameController.clear();
    FocusScope.of(context).unfocus();
    setState(() {});
  }

  void _editPlayer(Player player) {
    final controller = TextEditingController(text: player.name);
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.cardLight,
        title: const Text('Editar jogador', style: AppTextStyles.h3),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Nome do jogador'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              final newName = controller.text.trim();
              if (newName.isNotEmpty) {
                context.read<PlayersProvider>().renamePlayer(player, newName);
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Salvar'),
          ),
          TextButton(
            onPressed: () {
              context.read<PlayersProvider>().removePlayer(player);
              Navigator.pop(dialogContext);
            },
            child: const Text('Remover', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final playersProvider = context.watch<PlayersProvider>();
    final players = playersProvider.players;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 24),
                children: [
                  Text('Quem vai jogar?', style: AppTextStyles.h1),
                  const SizedBox(height: 8),
                  Text('Cadastre a família antes de partir', style: AppTextStyles.body),
                  const SizedBox(height: 24),
                  for (final player in players) ...[
                    _PlayerCard(player: player, onEdit: () => _editPlayer(player)),
                    const SizedBox(height: 14),
                  ],
                  _AddPlayerBlock(
                    nameController: _nameController,
                    selectedColor: _selectedColor,
                    onColorSelected: (c) => setState(() => _selectedColor = c),
                    onAdd: _addPlayer,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 8, 28, 20),
              child: PrimaryButton(
                label: 'Continuar',
                onPressed: players.isEmpty ? null : () => Navigator.of(context).maybePop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayerCard extends StatelessWidget {
  const _PlayerCard({required this.player, required this.onEdit});

  final Player player;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppRadii.card),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          PlayerAvatar(player: player, showBorder: false),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(player.name, style: AppTextStyles.cardTitle),
                const SizedBox(height: 2),
                Text('${player.totalScore} pontos', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _AddPlayerBlock extends StatelessWidget {
  const _AddPlayerBlock({
    required this.nameController,
    required this.selectedColor,
    required this.onColorSelected,
    required this.onAdd,
  });

  final TextEditingController nameController;
  final Color selectedColor;
  final ValueChanged<Color> onColorSelected;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.dashedBorder, width: 1.4),
        borderRadius: BorderRadius.circular(AppRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Adicionar jogador', style: AppTextStyles.cardTitle),
          const SizedBox(height: 12),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: 'Nome do jogador',
              filled: true,
              fillColor: AppColors.cardLight,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadii.cardSmall),
                borderSide: BorderSide.none,
              ),
            ),
            onSubmitted: (_) => onAdd(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final color in AppColors.playerPalette) ...[
                GestureDetector(
                  onTap: () => onColorSelected(color),
                  child: Container(
                    width: 26,
                    height: 26,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: selectedColor == color
                          ? Border.all(color: AppColors.textPrimary, width: 2.5)
                          : null,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
              ),
              child: const Text(
                '+ Adicionar',
                style: TextStyle(
                  fontFamily: 'Baloo2',
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: AppColors.cream,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
