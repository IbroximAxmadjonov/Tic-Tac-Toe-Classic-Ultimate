part of 'home_setup_bloc.dart';

// const _keepBotSymbol = Object();

class HomeSetupState extends Equatable {
  final GameMode gameMode;
  final int selectedSize;
  final SaveGame saveGame;
  final PlayMode playMode;
  final PlayerSymbol botSymbol;

  const HomeSetupState({
    this.gameMode = InitialState.gameMode,
    this.selectedSize = InitialState.selectedSize,
    this.saveGame = InitialState.saveGame,
    this.playMode = InitialState.playMode,
    this.botSymbol = InitialState.botSymbol,
  });

  @override
  List<Object?> get props => [
    gameMode,
    selectedSize,
    saveGame,
    playMode,
    botSymbol,
  ];

  HomeSetupState copyWith({
    GameMode? gameMode,
    int? selectedSize,
    SaveGame? saveGame,
    PlayMode? playMode,
    // Object? botSymbol = _keepBotSymbol,
    PlayerSymbol? botSymbol,
  }) {
    return HomeSetupState(
      gameMode: gameMode ?? this.gameMode,
      selectedSize: selectedSize ?? this.selectedSize,
      saveGame: saveGame ?? this.saveGame,
      playMode: playMode ?? this.playMode,
      // botSymbol: identical(botSymbol, _keepBotSymbol)
      //     ? this.botSymbol
      //     : botSymbol as PlayerSymbol?,
      botSymbol: botSymbol ?? this.botSymbol,
    );
  }
}
