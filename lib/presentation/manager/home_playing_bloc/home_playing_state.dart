part of 'home_playing_bloc.dart';

class HomePlayingState extends Equatable {
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;
  final GameResult gameResult;
  final GameConfigEntity gameConfig;

  const HomePlayingState({
    this.gameResult = GameResult.draw,
    required this.gridItems,
    required this.gameState,
    required this.gameConfig,
  });

  bool get isBotTurn {
    if (gameConfig.playMode != PlayMode.withBot) return false;
    if (gameState.isFinished) return false;
    return switch (gameConfig.botSymbol) {
      PlayerSymbol.x => gameState.currentSymbol == PlayerSymbol.x,
      PlayerSymbol.o => gameState.currentSymbol == PlayerSymbol.o,
      null => false,
    };
  }

  @override
  List<Object?> get props => [gridItems, gameState, gameResult, gameConfig];

  HomePlayingState copyWith({
    GridItemsEntity? gridItems,
    GameStateEntity? gameState,
    GameResult? gameResult,
    GameConfigEntity? gameConfig,
  }) {
    return HomePlayingState(
      gameResult: gameResult ?? this.gameResult,
      gridItems: gridItems ?? this.gridItems,
      gameState: gameState ?? this.gameState,
      gameConfig: gameConfig ?? this.gameConfig,
    );
  }
}
