import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:viagem_legal/data/trivia_data.dart';
import 'package:viagem_legal/services/storage_service.dart';
import 'package:viagem_legal/services/trivia_progress_service.dart';

void main() {
  setUp(() async {
    Hive.init('.dart_tool/test_hive');
    StorageService.settingsBox = await Hive.openBox('trivia_progress_test_settings');
    await StorageService.settingsBox.clear();
  });

  tearDown(() async {
    await StorageService.settingsBox.flush();
    await StorageService.settingsBox.deleteFromDisk();
  });

  test('pickUnseen never repeats a question until the bank is exhausted', () {
    final seenTexts = <String>{};
    final rounds = (triviaQuestions.length / 10).floor();

    for (var i = 0; i < rounds; i++) {
      final round = TriviaProgressService.pickUnseen(
        triviaQuestions,
        10,
        (pool) => pool.shuffle(),
      );
      expect(round.length, 10);
      for (final q in round) {
        expect(seenTexts.contains(q.question), isFalse,
            reason: 'Question repeated before the bank was exhausted: ${q.question}');
        seenTexts.add(q.question);
      }
    }
  });

  test('reset() clears progress so questions can repeat again', () {
    final firstRound = TriviaProgressService.pickUnseen(
      triviaQuestions,
      10,
      (pool) => pool.shuffle(),
    );
    TriviaProgressService.reset();
    final afterReset = TriviaProgressService.pickUnseen(
      [...firstRound],
      10,
      (pool) => pool.shuffle(),
    );
    final firstTexts = firstRound.map((q) => q.question).toSet();
    final afterTexts = afterReset.map((q) => q.question).toSet();
    expect(firstTexts, equals(afterTexts));
  });
}
