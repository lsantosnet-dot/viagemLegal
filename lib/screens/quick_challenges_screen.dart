import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/challenges_data.dart';
import '../models/quick_challenge.dart';
import '../state/players_provider.dart';
import '../state/turn_manager.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/player_avatar.dart';
import '../widgets/primary_button.dart';
import 'round_summary_screen.dart';

const _challengesPerRound = 6;
const _challengePoints = 20;

const _typeLabels = {
  ChallengeType.listar: 'Liste antes do tempo acabar',
  ChallengeType.completarFrase: 'Complete a frase em voz alta',
  ChallengeType.palavraRapida: 'Palavra rápida',
};

enum _RoundState { ready, running, timeUp }

class QuickChallengesScreen extends StatefulWidget {
  const QuickChallengesScreen({super.key});

  @override
  State<QuickChallengesScreen> createState() => _QuickChallengesScreenState();
}

class _QuickChallengesScreenState extends State<QuickChallengesScreen> {
  late final List<QuickChallenge> _round;
  late final TurnManager _turns;
  int _index = 0;
  int _secondsLeft = 0;
  Timer? _timer;
  _RoundState _state = _RoundState.ready;
  final Map<String, int> _roundScores = {};

  @override
  void initState() {
    super.initState();
    final shuffled = [...quickChallenges]..shuffle(Random());
    _round = shuffled.take(_challengesPerRound).toList();
    final players = context.read<PlayersProvider>().players;
    _turns = TurnManager(players);
    _secondsLeft = _challenge.seconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  QuickChallenge get _challenge => _round[_index];

  void _startCountdown() {
    setState(() {
      _state = _RoundState.running;
      _secondsLeft = _challenge.seconds;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _secondsLeft -= 1;
        if (_secondsLeft <= 0) {
          _secondsLeft = 0;
          _state = _RoundState.timeUp;
          _timer?.cancel();
        }
      });
    });
  }

  void _resolve(bool succeeded) {
    _timer?.cancel();
    final player = _turns.current;
    final points = succeeded ? _challengePoints : 0;
    _roundScores.update(player.id, (v) => v + points, ifAbsent: () => points);
    context.read<PlayersProvider>().registerRoundResult(player, scoreDelta: points);

    if (_index + 1 >= _round.length) {
      _finishRound();
    } else {
      setState(() {
        _index += 1;
        _state = _RoundState.ready;
        _secondsLeft = _challenge.seconds;
      });
      _turns.next();
    }
  }

  void _finishRound() {
    final playersProvider = context.read<PlayersProvider>();
    for (final p in _turns.players) {
      playersProvider.registerGameCompleted(p);
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => RoundSummaryScreen(
          gameTitle: 'Desafios Rápidos',
          roundScores: _roundScores,
          players: _turns.players,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final player = _turns.current;
    final progress = _challenge.seconds == 0 ? 0.0 : _secondsLeft / _challenge.seconds;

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
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.yellow,
                    borderRadius: BorderRadius.circular(AppRadii.cardLarge),
                    boxShadow: AppShadows.card,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _typeLabels[_challenge.type] ?? '',
                        style: AppTextStyles.bodySmallBold.copyWith(color: AppColors.textPrimary.withValues(alpha: 0.7)),
                      ),
                      const SizedBox(height: 14),
                      Text(_challenge.prompt, style: AppTextStyles.h2.copyWith(fontSize: 24)),
                      const SizedBox(height: 28),
                      Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 120,
                              height: 120,
                              child: CircularProgressIndicator(
                                value: _state == _RoundState.ready ? 1 : progress,
                                strokeWidth: 8,
                                backgroundColor: Colors.white.withValues(alpha: 0.4),
                                valueColor: AlwaysStoppedAnimation(
                                  _state == _RoundState.timeUp ? Colors.red : AppColors.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              _state == _RoundState.timeUp ? 'Tempo!' : '$_secondsLeft s',
                              style: AppTextStyles.h2.copyWith(fontSize: 26),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (_state == _RoundState.ready)
                PrimaryButton(label: 'Iniciar desafio', onPressed: _startCountdown)
              else if (_state == _RoundState.running)
                PrimaryButton(
                  label: 'Consegui!',
                  color: AppColors.green,
                  onPressed: () => _resolve(true),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _resolve(false),
                        child: const Text('Não consegui'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: PrimaryButton(
                        label: 'Consegui!',
                        color: AppColors.green,
                        onPressed: () => _resolve(true),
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
