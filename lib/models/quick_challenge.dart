enum ChallengeType { listar, completarFrase, palavraRapida }

/// Desafio rápido cronometrado: listar itens de uma categoria, completar
/// uma frase, ou dizer uma palavra de determinado tema antes do tempo acabar.
class QuickChallenge {
  const QuickChallenge({
    required this.type,
    required this.prompt,
    this.seconds = 30,
    this.hint,
  });

  final ChallengeType type;
  final String prompt;
  final int seconds;
  final String? hint;
}
