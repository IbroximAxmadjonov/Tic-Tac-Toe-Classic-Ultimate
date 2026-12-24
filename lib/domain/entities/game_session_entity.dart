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
  final PlayMode playMode;

  const GameSessionEntity({
    required this.id,
    required this.sessionName,
    required this.playerX,
    required this.playerO,
    required this.result,
    required this.gameMode,
    required this.playMode,
    required this.playedAt,
  });

  @override
  List<Object?> get props => [
    id,
    sessionName,
    playerX,
    playerO,
    result,
    playedAt,
    gameMode,
    playMode,
  ];
}
