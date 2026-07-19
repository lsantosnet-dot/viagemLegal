/// Categorias de palavras sorteadas para montar uma "história maluca"
/// no estilo mad-libs, preenchendo lacunas de um template.
class StoryTemplate {
  const StoryTemplate({required this.title, required this.parts});

  final String title;

  /// Partes alternadas: texto fixo e placeholders (`{personagem}`,
  /// `{lugar}`, `{objeto}`, `{adjetivo}`, `{verbo}`, `{animal}`, `{numero}`,
  /// `{comida}`, `{som}`).
  final String parts;
}
