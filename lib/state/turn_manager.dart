import '../models/player.dart';

/// Rotação simples de turnos entre os jogadores cadastrados, usada por
/// todos os mini-jogos para decidir de quem é a vez.
class TurnManager {
  TurnManager(this.players) : assert(players.isNotEmpty);

  final List<Player> players;
  int _index = 0;

  Player get current => players[_index % players.length];

  Player next() {
    _index = (_index + 1) % players.length;
    return current;
  }
}
