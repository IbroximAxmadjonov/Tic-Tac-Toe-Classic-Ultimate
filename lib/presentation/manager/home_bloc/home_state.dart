part of 'home_bloc.dart';

abstract class HomeState extends Equatable {}

class HomeInitialState extends HomeState {
  @override
  List<Object?> get props => [];
}

class HomeSetupState extends HomeState {
  final GameMode gameMode;
  final int selectedSize;
  final SaveGame saveGame;

  HomeSetupState({
    required this.gameMode,
    required this.selectedSize,
    this.saveGame = SaveGame.no,
  });

  @override
  List<Object?> get props => [gameMode, selectedSize, saveGame];

  HomeSetupState copyWith({
    GameMode? gameMode,
    int? selectedSize,
    SaveGame? saveGame,
  }) {
    return HomeSetupState(
      gameMode: gameMode ?? this.gameMode,
      selectedSize: selectedSize ?? this.selectedSize,
      saveGame: saveGame ?? this.saveGame,
    );
  }
}

class HomePlayingState extends HomeState {
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;
  final String sessionName;
  final String playerX;
  final String playerO;

  HomePlayingState({
    required this.playerX,
    required this.playerO,
    required this.sessionName,
    required this.gridItems,
    required this.gameState,
  });

  HomePlayingState copyWith({
    String? playerX,
    String? playerO,
    String? sessionName,
    GridItemsEntity? gridItems,
    GameStateEntity? gameState,
  }) {
    return HomePlayingState(
      playerX: playerX ?? this.playerX,
      playerO: playerO ?? this.playerO,
      sessionName: sessionName ?? this.sessionName,
      gridItems: gridItems ?? this.gridItems,
      gameState: gameState ?? this.gameState,
    );
  }

  @override
  List<Object?> get props => [playerX, playerO, gridItems, gameState, sessionName];
}

class HomeFinishedState extends HomeState {
  final GameStateEntity gameState;
  final GridItemsEntity gameGridItems;
  final GameResult winnerPlayer;
  final String sessionName;
  final String playerX;
  final String playerO;


  HomeFinishedState({
    required this.playerX,
    required this.playerO,
    required this.sessionName,
    required this.gameState,
    required this.winnerPlayer,
    required this.gameGridItems,
  });

  @override
  List<Object?> get props => [playerX, playerO, sessionName, winnerPlayer, gameState, gameGridItems];
}
