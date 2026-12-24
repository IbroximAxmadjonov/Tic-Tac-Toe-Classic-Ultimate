import 'package:equatable/equatable.dart';

import '../constants/enums.dart';

class GameConfigEntity extends Equatable {
  final GameMode gameMode;
  final PlayMode playMode;
  final int boardSize; // используется для expanded / threeInARow
  final PlayerSymbol
  botSymbol; // PlayerSymbol.x если withPlayer, иначе вывор игрока
  final SaveGame saveGame;
  final String playerX;
  final String playerO;

  const GameConfigEntity({
    required this.gameMode,
    required this.playMode,
    required this.boardSize,
    required this.botSymbol,
    required this.saveGame,
    required this.playerX,
    required this.playerO,
  });

  @override
  List<Object?> get props => [
    gameMode,
    boardSize,
    playMode,
    botSymbol,
    saveGame,
    playerX,
    playerO,
  ];

  GameConfigEntity copyWith({
    GameMode? gameMode,
    int? boardSize,
    PlayMode? playMode,
    PlayerSymbol? botSymbol,
    SaveGame? saveGame,
    String? playerX,
    String? playerO,
  }) {
    return GameConfigEntity(
      gameMode: gameMode ?? this.gameMode,
      boardSize: boardSize ?? this.boardSize,
      playMode: playMode ?? this.playMode,
      botSymbol: botSymbol ?? this.botSymbol,
      saveGame: saveGame ?? this.saveGame,
      playerX: playerX ?? this.playerX,
      playerO: playerO ?? this.playerO,
    );
  }
}
