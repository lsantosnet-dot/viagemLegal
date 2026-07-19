import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/guessing_data.dart';
import '../models/guessing_item.dart';
import '../models/player.dart';
import '../services/tts_service.dart';
import '../state/players_provider.dart';
import '../state/settings_provider.dart';
import '../state/turn_manager.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/player_avatar.dart';
import '../widgets/primary_button.dart';
import 'round_summary_screen.dart';

const _itemsPerRound = 8;

const _categoryLabels = {
  GuessingCategory.pessoa: 'Pessoa famosa',
  GuessingCategory.animal: 'Animal',
  GuessingCategory.objeto: 'Objeto',
  GuessingCategory.personagem: 'Personagem',
  GuessingCategory.profissao: 'Profissão',
  GuessingCategory.lugar: 'Lugar',
};

const _accentMap = <String, String>{
  'á': 'a', 'à': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a',
  'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
  'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i',
  'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o',
  'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u',
  'ç': 'c', 'ñ': 'n', 'ý': 'y', 'ÿ': 'y',
};

/// Normaliza texto para comparar respostas sem exigir acentuação, sem
/// distinguir maiúsculas/minúsculas e ignorando espaços extras.
String _normalizeAnswer(String input) {
  final lower = input.trim().toLowerCase();
  final buffer = StringBuffer();
  for (final char in lower.split('')) {
    buffer.write(_accentMap[char] ?? char);
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ');
}

class GuessingScreen extends StatefulWidget {
  const GuessingScreen({super.key});

  @override
  State<GuessingScreen> createState() => _GuessingScreenState();
}

class _GuessingScreenState extends State<GuessingScreen> {
  late final List<GuessingItem> _round;
  late final TurnManager _turns;
  final _answerController = TextEditingController();
  int _index = 0;
  int _cluesRevealed = 1;
  bool _resolved = false;
  bool _wasCorrect = false;
  final Map<String, int> _roundScores = {};

  @override
  void initState() {
    super.initState();
    final shuffled = [...guessingItems]..shuffle(Random());
    _round = shuffled.take(_itemsPerRound).toList();
    final players = context.read<PlayersProvider>().players;
    _turns = TurnManager(players);
  }

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  GuessingItem get _item => _round[_index];
  int get _maxClues => _item.clues.length;

  int get _pointsIfCorrectNow => max(40 - (_cluesRevealed - 1) * 10, 10);

  void _speakClue() {
    final settings = context.read<SettingsProvider>();
    if (!settings.narratorEnabled) return;
    TtsService.instance.speak(_item.clues[_cluesRevealed - 1]);
  }

  void _revealNext() {
    if (_resolved || _cluesRevealed >= _maxClues) return;
    setState(() => _cluesRevealed += 1);
  }

  void _verify() {
    if (_resolved) return;
    final typed = _answerController.text.trim();
    final isCorrect = typed.isNotEmpty && _normalizeAnswer(typed) == _normalizeAnswer(_item.answer);
    final player = _turns.current;
    if (isCorrect) {
      final points = _pointsIfCorrectNow;
      _roundScores.update(player.id, (v) => v + points, ifAbsent: () => points);
      context.read<PlayersProvider>().registerRoundResult(player, scoreDelta: points);
    }
    setState(() {
      _resolved = true;
      _wasCorrect = isCorrect;
    });
    _advance();
  }

  void _skip() {
    if (_resolved) return;
    setState(() {
      _resolved = true;
      _wasCorrect = false;
    });
    _advance();
  }

  void _advance() {
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      if (_index + 1 >= _round.length) {
        _finishRound();
      } else {
        setState(() {
          _index += 1;
          _cluesRevealed = 1;
          _resolved = false;
        });
        _answerController.clear();
        _turns.next();
      }
    });
  }

  void _finishRound() {
    final playersProvider = context.read<PlayersProvider>();
    for (final p in _turns.players) {
      playersProvider.registerGameCompleted(p, game: CompletedGame.guessing);
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => RoundSummaryScreen(
          gameTitle: 'Adivinhações',
          roundScores: _roundScores,
          players: _turns.players,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final player = _turns.current;
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close, color: AppColors.textPrimary),
                  ),
                  PlayerAvatar(player: player, size: 36),
                  const SizedBox(width: 10),
                  RichText(
                    text: TextSpan(
                      style: AppTextStyles.body.copyWith(fontSize: 15),
                      children: [
                        const TextSpan(text: 'Vez de '),
                        TextSpan(text: player.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text('${_index + 1}/${_round.length}', style: AppTextStyles.bodySmall),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.green.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  _categoryLabels[_item.category] ?? '',
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.green, fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.cardLight,
                    borderRadius: BorderRadius.circular(AppRadii.cardLarge),
                    boxShadow: AppShadows.card,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('Quem sou eu?', style: AppTextStyles.h2)),
                          GestureDetector(
                            onTap: _speakClue,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(color: AppColors.orange, shape: BoxShape.circle),
                              child: const Icon(Icons.volume_up_rounded, color: Colors.white, size: 20),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _cluesRevealed,
                          separatorBuilder: (_, _) => const SizedBox(height: 12),
                          itemBuilder: (context, i) => Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${i + 1}.', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800)),
                              const SizedBox(width: 8),
                              Expanded(child: Text(_item.clues[i], style: AppTextStyles.body.copyWith(color: AppColors.textPrimary, fontSize: 17))),
                            ],
                          ),
                        ),
                      ),
                      if (_resolved) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              _wasCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                              color: _wasCorrect ? AppColors.green : Colors.red,
                              size: 22,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _wasCorrect ? 'Você acertou!' : 'Não foi dessa vez',
                              style: AppTextStyles.h3.copyWith(
                                color: _wasCorrect ? AppColors.green : Colors.red,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Resposta: ${_item.answer}',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _answerController,
                enabled: !_resolved,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => _verify(),
                decoration: InputDecoration(
                  hintText: 'Digite sua resposta',
                  filled: true,
                  fillColor: AppColors.cream,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.cardSmall),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              if (!_resolved) ...[
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Vale até $_pointsIfCorrectNow pontos nesta tentativa',
                    style: AppTextStyles.bodySmall,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _cluesRevealed < _maxClues ? _revealNext : null,
                        child: Text(_cluesRevealed < _maxClues ? 'Nova dica (-10 pts)' : 'Sem mais dicas'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextButton(
                        onPressed: _skip,
                        child: const Text('Pular'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Verificar',
                  color: AppColors.green,
                  onPressed: _verify,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
