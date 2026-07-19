import '../models/trivia_question.dart';
import 'storage_service.dart';

/// Controla quais perguntas de Trivia já apareceram nesta viagem, para
/// que uma rodada nova não repita perguntas já mostradas até o banco
/// inteiro se esgotar. Persistido localmente (Hive) — some se resetado.
class TriviaProgressService {
  TriviaProgressService._();

  static const _kSeenKey = 'trivia_seen_questions';

  static Set<String> _getSeen() {
    final list = StorageService.settingsBox.get(_kSeenKey, defaultValue: const <String>[]) as List;
    return list.cast<String>().toSet();
  }

  /// Devolve até [count] perguntas ainda não vistas, sorteadas de [bank].
  /// Se não houver perguntas suficientes não vistas, o progresso é
  /// resetado e a rodada é sorteada do banco completo novamente.
  static List<TriviaQuestion> pickUnseen(
    List<TriviaQuestion> bank,
    int count,
    void Function(List<TriviaQuestion>) shuffleInPlace,
  ) {
    final seen = _getSeen();
    var pool = bank.where((q) => !seen.contains(q.question)).toList();
    if (pool.length < count) {
      reset();
      pool = [...bank];
    }
    shuffleInPlace(pool);
    final round = pool.take(count).toList();
    _markSeen(round.map((q) => q.question));
    return round;
  }

  static void _markSeen(Iterable<String> questionTexts) {
    final seen = _getSeen()..addAll(questionTexts);
    StorageService.settingsBox.put(_kSeenKey, seen.toList());
  }

  static void reset() {
    StorageService.settingsBox.delete(_kSeenKey);
  }
}
