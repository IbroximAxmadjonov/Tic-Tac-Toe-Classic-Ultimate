import 'package:equatable/equatable.dart';

import '../constants/enums.dart';

class GameSessionEntity extends Equatable {
  final int id;
  final String sessionName;
  final String playerX;
  final String playerO;
  final GameResult result;
  final DateTime playedAt;
  final GameMode gameMode;

  const GameSessionEntity({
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

  @override
  List<Object?> get props => [
    id,
    sessionName,
    playerX,
    playerO,
    result,
    playedAt,
    gameMode,
  ];
}
