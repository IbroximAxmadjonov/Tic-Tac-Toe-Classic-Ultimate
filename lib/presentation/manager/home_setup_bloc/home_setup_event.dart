part of 'home_setup_bloc.dart';

abstract class HomeSetupEvent extends Equatable {}

/// LoadSetupHomeEvent — загрузить настройки игры
class LoadHomeSetupEvent extends HomeSetupEvent {
  @override
  List<Object?> get props => [];
}

/// ResetToHomeSetupEvent — сбросить настройки игры
class ResumeToHomeSetupEvent extends HomeSetupEvent {
  final GameMode gameMode;
  final int selectedSize;
  final SaveGame saveGame;
  final PlayMode playMode;
  final PlayerSymbol? botSymbol;

  ResumeToHomeSetupEvent({
    required this.gameMode,
    required this.selectedSize,
    required this.saveGame,
    required this.playMode,
    required this.botSymbol,
  });
  @override
  List<Object?> get props => [
    gameMode,
    selectedSize,
    saveGame,
    playMode,
    botSymbol,
  ];
}

/// ChangeGameModeSetupHomeEvent — изменить режим игры
class ChangeGameModeHomeSetupEvent extends HomeSetupEvent {
  final GameMode gameMode;

  ChangeGameModeHomeSetupEvent({required this.gameMode});

  @override
  List<Object?> get props => [gameMode];
}

/// ChangeSelectedSizeSetupHomeEvent — изменить размер сетки
class ChangeSelectedSizeHomeSetupEvent extends HomeSetupEvent {
  final int selectedSize;

  ChangeSelectedSizeHomeSetupEvent({required this.selectedSize});

  @override
  List<Object?> get props => [selectedSize];
}

/// ChangeSaveGameSetupHomeEvent — изменить сохранение игры
class ChangeSaveGameHomeSetupEvent extends HomeSetupEvent {
  final SaveGame saveGame;

  ChangeSaveGameHomeSetupEvent({required this.saveGame});

  @override
  List<Object?> get props => [saveGame];
}

/// ChangePlayModeHomeSetupEvent — изменить режим игры (PvP PvB)
class ChangePlayModeHomeSetupEvent extends HomeSetupEvent {
  final PlayMode playMode;

  ChangePlayModeHomeSetupEvent({required this.playMode});

  @override
  List<Object?> get props => [playMode];
}

/// ChangeBotSymbolHomeSetupEvent — изменить ход бота
class ChangeBotSymbolHomeSetupEvent extends HomeSetupEvent {
  // final BotSymbol? botSymbol;
  final PlayerSymbol? botSymbol;

  ChangeBotSymbolHomeSetupEvent({required this.botSymbol});

  @override
  List<Object?> get props => [botSymbol];
}
