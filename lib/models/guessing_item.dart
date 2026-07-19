enum GuessingCategory { pessoa, animal, objeto, personagem, profissao, lugar }

/// Item do jogo "Quem sou eu?": um nome secreto revelado por dicas
/// progressivas até alguém acertar.
class GuessingItem {
  const GuessingItem({
    required this.category,
    required this.answer,
    required this.clues,
  });

  final GuessingCategory category;
  final String answer;

  /// Dicas em ordem da mais difícil (vale mais pontos) para a mais fácil.
  final List<String> clues;
}
