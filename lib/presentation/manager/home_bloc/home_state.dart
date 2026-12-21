// part of 'home_bloc.dart';
//
// const _keepBotSymbol = Object();
//
// abstract class HomeState extends Equatable {}
//
// class HomeInitialState extends HomeState {
//   @override
//   List<Object?> get props => [];
// }
//
// class HomeSetupState extends HomeState {
//   final GameMode gameMode;
//   final int selectedSize;
//   final SaveGame saveGame;
//   final PlayMode playMode;
//   final BotSymbol? botSymbol;
//
//   HomeSetupState({
//     required this.gameMode,
//     required this.selectedSize,
//     this.saveGame = SaveGame.no,
//     this.playMode = PlayMode.withPlayer,
//     this.botSymbol,
//   });
//
//   @override
//   List<Object?> get props => [gameMode, selectedSize, saveGame, playMode, botSymbol];
//
//   HomeSetupState copyWith({
//     GameMode? gameMode,
//     int? selectedSize,
//     SaveGame? saveGame,
//     PlayMode? playMode,
//     Object? botSymbol = _keepBotSymbol,
//   }) {
//     return HomeSetupState(
//       gameMode: gameMode ?? this.gameMode,
//       selectedSize: selectedSize ?? this.selectedSize,
//       saveGame: saveGame ?? this.saveGame,
//       playMode: playMode ?? this.playMode,
//       botSymbol: identical(botSymbol, _keepBotSymbol)
//           ? this.botSymbol
//           : botSymbol as BotSymbol?,
//     );
//   }
// }
//
// class HomePlayingState extends HomeState {
//   final GridItemsEntity gridItems;
//   final GameStateEntity gameState;
//   final String playerX;
//   final String playerO;
//   final PlayMode playMode;
//   final BotSymbol? botSymbol;
//
//   HomePlayingState({
//     required this.playerX,
//     required this.playerO,
//     required this.gridItems,
//     required this.gameState,
//     required this.playMode,
//     required this.botSymbol,
//   });
//
//   bool get isBotTurn {
//     if (playMode != PlayMode.withBot) return false;
//     if (gameState.gameStatus != GameStatus.playing) return false;
//     return switch (botSymbol) {
//       BotSymbol.x => gameState.currentSymbol == PlayerSymbol.x,
//       BotSymbol.o => gameState.currentSymbol == PlayerSymbol.o,
//       null => false,
//     };
//   }
//
//   HomePlayingState copyWith({
//     String? playerX,
//     String? playerO,
//     GridItemsEntity? gridItems,
//     GameStateEntity? gameState,
//   }) {
//     return HomePlayingState(
//       playerX: playerX ?? this.playerX,
//       playerO: playerO ?? this.playerO,
//       gridItems: gridItems ?? this.gridItems,
//       gameState: gameState ?? this.gameState,
//       playMode: playMode,
//       botSymbol: botSymbol,
//     );
//   }
//
//   @override
//   List<Object?> get props => [
//     playerX,
//     playerO,
//     gridItems,
//     gameState,
//     playMode,
//     botSymbol,
//   ];
// }
//
// class HomeFinishedState extends HomeState {
//   final GameStateEntity gameState;
//   final GridItemsEntity gameGridItems;
//   final GameResult winnerPlayer;
//   final String sessionName;
//   final String playerX;
//   final String playerO;
//   final PlayMode playMode;
//   final BotSymbol? botSymbol;
//
//   HomeFinishedState({
//     required this.playerX,
//     required this.playerO,
//     required this.sessionName,
//     required this.gameState,
//     required this.winnerPlayer,
//     required this.gameGridItems,
//     required this.playMode,
//     required this.botSymbol,
//   });
//
//   @override
//   List<Object?> get props => [
//     playerX,
//     playerO,
//     sessionName,
//     winnerPlayer,
//     gameState,
//     gameGridItems,
//     playMode,
//     botSymbol,
//   ];
// }
