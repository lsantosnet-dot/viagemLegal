import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/story_data.dart';
import '../models/player.dart';
import '../models/story_bank.dart';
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

const _storiesPerRound = 5;
const _storytellerPoints = 15;

final _placeholderPattern = RegExp(r'\{(\w+)\}');

const _wordBanksByKey = {
  'personagem': StoryWordBanks.personagem,
  'lugar': StoryWordBanks.lugar,
  'objeto': StoryWordBanks.objeto,
  'adjetivo': StoryWordBanks.adjetivo,
  'verbo': StoryWordBanks.verbo,
  'animal': StoryWordBanks.animal,
  'numero': StoryWordBanks.numero,
  'comida': StoryWordBanks.comida,
  'som': StoryWordBanks.som,
};

String _fillTemplate(StoryTemplate template, Random random) {
  return template.parts.replaceAllMapped(_placeholderPattern, (match) {
    final key = match.group(1)!;
    final bank = _wordBanksByKey[key];
    if (bank == null || bank.isEmpty) return match.group(0)!;
    return bank[random.nextInt(bank.length)];
  });
}

class CrazyStoriesScreen extends StatefulWidget {
  const CrazyStoriesScreen({super.key});

  @override
  State<CrazyStoriesScreen> createState() => _CrazyStoriesScreenState();
}

class _CrazyStoriesScreenState extends State<CrazyStoriesScreen> {
  final _random = Random();
  late final TurnManager _turns;
  int _round = 1;
  late StoryTemplate _template;
  late String _story;
  final Map<String, int> _roundScores = {};

  @override
  void initState() {
    super.initState();
    final players = context.read<PlayersProvider>().players;
    _turns = TurnManager(players);
    _rollNewStory();
  }

  void _rollNewStory() {
    _template = storyTemplates[_random.nextInt(storyTemplates.length)];
    _story = _fillTemplate(_template, _random);
  }

  void _speak() {
    final settings = context.read<SettingsProvider>();
    if (!settings.narratorEnabled) return;
    TtsService.instance.speak(_story);
  }

  void _nextRound() {
    final player = _turns.current;
    _roundScores.update(player.id, (v) => v + _storytellerPoints, ifAbsent: () => _storytellerPoints);
    context.read<PlayersProvider>().registerRoundResult(player, scoreDelta: _storytellerPoints);

    if (_round >= _storiesPerRound) {
      _finishRound();
      return;
    }
    setState(() {
      _round += 1;
      _rollNewStory();
    });
    _turns.next();
  }

  void _finishRound() {
    final playersProvider = context.read<PlayersProvider>();
    for (final p in _turns.players) {
      playersProvider.registerGameCompleted(p, game: CompletedGame.stories);
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => RoundSummaryScreen(
          gameTitle: 'Histórias Malucas',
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
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.body.copyWith(fontSize: 15),
                        children: [
                          const TextSpan(text: 'Narrador(a): '),
                          TextSpan(text: player.name, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                        ],
                      ),
                    ),
                  ),
                  Text('$_round/$_storiesPerRound', style: AppTextStyles.bodySmall),
                ],
              ),
              const SizedBox(height: 22),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.purple,
                    borderRadius: BorderRadius.circular(AppRadii.cardLarge),
                    boxShadow: AppShadows.card,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(_template.title,
                                style: AppTextStyles.h2.copyWith(color: Colors.white)),
                          ),
                          GestureDetector(
                            onTap: _speak,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.25), shape: BoxShape.circle),
                              child: const Icon(Icons.volume_up_rounded, color: Colors.white, size: 20),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            _story,
                            style: const TextStyle(
                              fontFamily: 'Nunito',
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                              height: 1.5,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(_rollNewStory),
                      child: const Text('Sortear de novo'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      label: 'Contei! (+$_storytellerPoints pts)',
                      color: AppColors.purple,
                      onPressed: _nextRound,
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
