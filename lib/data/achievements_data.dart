import '../models/achievement.dart';
import '../models/player.dart';
import '../theme/app_colors.dart';

/// Definições das conquistas do jogo. `isUnlocked` é reavaliada sempre
/// que as estatísticas do jogador mudam — nada fica hardcoded no perfil
/// além dos contadores brutos (streaks, acertos, jogos concluídos).
List<Achievement> buildAchievements() => [
      Achievement(
        id: 'rei_do_trivia',
        title: 'Rei do Trivia',
        description: '20 respostas certas na Trivia',
        color: AppColors.orange,
        isUnlocked: (Player p) => p.triviaCorrect >= 20,
      ),
      Achievement(
        id: 'mestre_adivinho',
        title: 'Mestre Adivinho',
        description: 'Complete o jogo de Adivinhações',
        color: AppColors.green,
        isUnlocked: (Player p) => p.guessingCompleted >= 1,
      ),
      Achievement(
        id: 'sequencia_de_ouro',
        title: 'Sequência de Ouro',
        description: '5 respostas certas seguidas',
        color: AppColors.yellow,
        isUnlocked: (Player p) => p.bestStreak >= 5,
      ),
      Achievement(
        id: 'contador_de_historias',
        title: 'Contador de Histórias',
        description: 'Participe de 3 Histórias Malucas',
        color: AppColors.purple,
        isUnlocked: (Player p) => p.storiesCompleted >= 3,
      ),
      Achievement(
        id: 'viajante_dedicado',
        title: 'Viajante Dedicado',
        description: 'Complete 5 mini-jogos na viagem',
        color: AppColors.orange,
        isUnlocked: (Player p) => p.gamesCompleted >= 5,
      ),
      Achievement(
        id: 'pontuacao_redonda',
        title: 'Pontuação Redonda',
        description: 'Alcance 500 pontos',
        color: AppColors.green,
        isUnlocked: (Player p) => p.totalScore >= 500,
      ),
      Achievement(
        id: 'sabe_tudo',
        title: 'Sabe-tudo da Família',
        description: '50 respostas certas na Trivia',
        color: AppColors.yellow,
        isUnlocked: (Player p) => p.triviaCorrect >= 50,
      ),
      Achievement(
        id: 'imparavel',
        title: 'Imparável',
        description: '10 respostas certas seguidas',
        color: AppColors.purple,
        isUnlocked: (Player p) => p.bestStreak >= 10,
      ),
    ];
