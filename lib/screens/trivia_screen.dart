import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/trivia_data.dart';
import '../models/trivia_question.dart';
import '../services/trivia_progress_service.dart';
import '../services/tts_service.dart';
import '../state/players_provider.dart';
import '../state/settings_provider.dart';
import '../state/turn_manager.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/player_avatar.dart';
import 'round_summary_screen.dart';

const _questionsPerRound = 10;

int _pointsFor(Difficulty d) {
  switch (d) {
    case Difficulty.facil:
      return 10;
    case Difficulty.medio:
      return 15;
    case Difficulty.dificil:
      return 20;
  }
}

/// Embaralha a ordem das alternativas de [q], recalculando o índice da
/// resposta certa. O banco de perguntas tem viés na posição da resposta
/// correta, então isso evita que dá pra "descobrir o padrão" jogando.
TriviaQuestion _withShuffledOptions(TriviaQuestion q, Random random) {
  final indices = List<int>.generate(q.options.length, (i) => i)..shuffle(random);
  return TriviaQuestion(
    category: q.category,
    difficulty: q.difficulty,
    question: q.question,
    options: [for (final i in indices) q.options[i]],
    correctIndex: indices.indexOf(q.correctIndex),
  );
}

class TriviaScreen extends StatefulWidget {
  const TriviaScreen({super.key});

  @override
  State<TriviaScreen> createState() => _TriviaScreenState();
}

class _TriviaScreenState extends State<TriviaScreen> {
  late final List<TriviaQuestion> _round;
  late final TurnManager _turns;
  int _index = 0;
  int? _selected;
  bool _locked = false;
  final Map<String, int> _roundScores = {};

  @override
  void initState() {
    super.initState();
    final random = Random();
    final picked = TriviaProgressService.pickUnseen(
      triviaQuestions,
      _questionsPerRound,
      (pool) => pool.shuffle(random),
    );
    _round = picked.map((q) => _withShuffledOptions(q, random)).toList();
    final players = context.read<PlayersProvider>().players;
    _turns = TurnManager(players);
  }

  TriviaQuestion get _question => _round[_index];

  void _speak() {
    final settings = context.read<SettingsProvider>();
    if (!settings.narratorEnabled) return;
    final buffer = StringBuffer(_question.question);
    for (var i = 0; i < _question.options.length; i++) {
      buffer.write('. ${String.fromCharCode(65 + i)}: ${_question.options[i]}');
    }
    TtsService.instance.speak(buffer.toString());
  }

  void _selectAnswer(int optionIndex) {
    if (_locked) return;
    setState(() {
      _selected = optionIndex;
      _locked = true;
    });

    final correct = optionIndex == _question.correctIndex;
    final player = _turns.current;
    final points = correct ? _pointsFor(_question.difficulty) : 0;
    _roundScores.update(player.id, (v) => v + points, ifAbsent: () => points);

    context.read<PlayersProvider>().registerRoundResult(
          player,
          scoreDelta: points,
          correct: correct,
          isTrivia: true,
        );

    Future.delayed(const Duration(milliseconds: 1600), () {
      if (!mounted) return;
      if (_index + 1 >= _round.length) {
        _finishRound();
      } else {
        setState(() {
          _index += 1;
          _selected = null;
          _locked = false;
        });
        _turns.next();
      }
    });
  }

  void _finishRound() {
    final playersProvider = context.read<PlayersProvider>();
    for (final p in _turns.players) {
      playersProvider.registerGameCompleted(p);
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => RoundSummaryScreen(
          gameTitle: 'Trivia Familiar',
          roundScores: _roundScores,
          players: _turns.players,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final player = _turns.current;
    final total = _round.length;

    return Scaffold(
      backgroundColor: AppColors.gameBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close, color: AppColors.gameTextOnDark),
                  ),
                  PlayerAvatar(player: player, size: 36, borderColor: AppColors.gameBg),
                  const SizedBox(width: 10),
                  RichText(
                    text: TextSpan(
                      style: AppTextStyles.body.copyWith(color: AppColors.gameTextOnDark, fontSize: 15),
                      children: [
                        const TextSpan(text: 'Vez de '),
                        TextSpan(text: player.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _speak,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow_rounded, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  for (var i = 0; i < total; i++)
                    Expanded(
                      child: Container(
                        height: 6,
                        margin: EdgeInsets.only(right: i == total - 1 ? 0 : 4),
                        decoration: BoxDecoration(
                          color: i <= _index ? AppColors.orange : AppColors.gameProgressEmpty,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Pergunta ${_index + 1} de $total · ${_question.category}',
                  style: AppTextStyles.bodySmall,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.gameSurface,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(_question.question, style: AppTextStyles.questionText),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.separated(
                  itemCount: _question.options.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final isCorrect = i == _question.correctIndex;
                    final isSelected = i == _selected;
                    Color bg = AppColors.gameSurfaceAlt;
                    if (_locked) {
                      if (isCorrect) {
                        bg = AppColors.orange;
                      } else if (isSelected) {
                        bg = const Color(0xFF6A3A3A);
                      }
                    }
                    return GestureDetector(
                      onTap: () => _selectAnswer(i),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: (_locked && isCorrect)
                              ? [BoxShadow(color: AppColors.orange.withValues(alpha: 0.5), blurRadius: 16)]
                              : null,
                        ),
                        child: Text(
                          '${String.fromCharCode(65 + i)}) ${_question.options[i]}',
                          style: AppTextStyles.answerText,
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (_locked) ...[
                const SizedBox(height: 14),
                _AnswerFeedback(
                  correct: _selected == _question.correctIndex,
                  correctAnswer: _question.correctAnswer,
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  OverlappingAvatars(players: _turns.players, size: 32, overlap: 10, borderColor: AppColors.gameBg),
                  const Spacer(),
                  Flexible(
                    child: Text(
                      _turns.players.map((p) => '${p.name} ${p.totalScore}').join(' · '),
                      style: AppTextStyles.bodySmall,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Mostra se o jogador acertou ou errou e revela a resposta certa,
/// exibido entre a rodada de respostas e o rodapé enquanto a pergunta
/// fica travada (bloqueio anterior ao avanço automático).
class _AnswerFeedback extends StatelessWidget {
  const _AnswerFeedback({required this.correct, required this.correctAnswer});

  final bool correct;
  final String correctAnswer;

  @override
  Widget build(BuildContext context) {
    final color = correct ? AppColors.green : Colors.redAccent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
              color: color,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              correct ? 'Você acertou!' : 'Você errou!',
              style: AppTextStyles.body.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Resposta certa: $correctAnswer',
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.gameTextOnDark),
        ),
      ],
    );
  }
}
