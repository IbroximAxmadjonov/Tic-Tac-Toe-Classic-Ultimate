part of 'home_playing_bloc.dart';

class HomePlayingState extends Equatable {
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;
  final GameResult gameResult;
  final String playerX;
  final String playerO;
  final PlayMode playMode;
  final BotSymbol? botSymbol;

  const HomePlayingState({
    required this.playerX,
    required this.playerO,
    required this.gameResult,
    required this.gridItems,
    required this.gameState,
    required this.playMode,
    required this.botSymbol,
  });

  bool get isBotTurn {
    if (playMode != PlayMode.withBot) return false;
    if (gameState.gameStatus != GameStatus.playing) return false;
    return switch (botSymbol) {
      BotSymbol.x => gameState.currentSymbol == PlayerSymbol.x,
      BotSymbol.o => gameState.currentSymbol == PlayerSymbol.o,
      null => false,
    };
  }

  @override
  List<Object?> get props => [
    playerX,
    playerO,
    gridItems,
    gameState,
    gameResult,
    playMode,
    botSymbol,
  ];

  HomePlayingState copyWith({
    String? playerX,
    String? playerO,
    GridItemsEntity? gridItems,
    GameStateEntity? gameState,
    GameResult? gameResult,
  }) {
    return HomePlayingState(
      playerX: playerX ?? this.playerX,
      playerO: playerO ?? this.playerO,
      gameResult: gameResult ?? this.gameResult,
      gridItems: gridItems ?? this.gridItems,
      gameState: gameState ?? this.gameState,
      playMode: playMode,
      botSymbol: botSymbol,
    );
  }
}
