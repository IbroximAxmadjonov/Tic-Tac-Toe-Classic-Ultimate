import '../constants/enums.dart';

class GameSessionEntity {
  final int id;
  final String sessionName;
  final String playerX;
  final String playerO;
  final GameResult result;
  final DateTime playedAt;
  final GameMode gameMode;

  GameSessionEntity({
    required this.id,
    required this.sessionName,
    required this.playerX,
    required this.playerO,
    required this.result,
    required this.gameMode,
    required this.playedAt,
  });

  GameSessionEntity copyWith({
    int? id,
    String? sessionName,
    String? playerX,
    String? playerO,
    GameResult? result,
    DateTime? playedAt,
    GameMode? gameMode,
  }) {
    return GameSessionEntity(
      id: id ?? this.id,
      sessionName: sessionName ?? this.sessionName,
      playerX: playerX ?? this.playerX,
      playerO: playerO ?? this.playerO,
      result: result ?? this.result,
      playedAt: playedAt ?? this.playedAt,
      gameMode: gameMode ?? this.gameMode,
    );
  }
}
