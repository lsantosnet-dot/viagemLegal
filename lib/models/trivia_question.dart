enum Difficulty { facil, medio, dificil }

/// Uma pergunta de múltipla escolha do banco de Trivia Familiar.
class TriviaQuestion {
  const TriviaQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    this.difficulty = Difficulty.medio,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final Difficulty difficulty;

  String get correctAnswer => options[correctIndex];
}
