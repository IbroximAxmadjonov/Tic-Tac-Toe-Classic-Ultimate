// import 'dart:async';
//
// import 'package:equatable/equatable.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:tic_tac_toe/domain/results/make_move_results.dart';
//
// import '../../../domain/bot/rule_based_bot/rule_based_bot.dart';
// import '../../../domain/constants/enums.dart';
// import '../../../domain/entities/entities.dart';
// import '../../../domain/handlers/make_move_handler.dart';
// import '../../../domain/repositories/main_repository.dart';
// import '../setting_bloc/setting_bloc.dart';
//
// part 'home_event.dart';
// part 'home_state.dart';
//
// class HomeBloc extends Bloc<HomeEvent, HomeState> {
//   final MainRepository _mainRepository;
//   final SettingBloc _settingBloc;
//   final RuleBasedBot _ruleBasedBot;
//   late final StreamSubscription<SettingState> _settingSubscription;
//
//   HomeBloc({
//     required this._mainRepository,
//     required this._settingBloc,
//     required this._ruleBasedBot,
//   }) : super(HomeInitialState()) {
//     on<LoadHomeEvent>(_onLoadHomeEvent);
//     on<ChangeGameModeHomeEvent>(_onChangeGameModeHomeEvent);
//     on<ChangeSelectedSizeHomeEvent>(_onChangeSelectedSizeHomeEvent);
//     on<ChangeSaveGameHomeEvent>(_onChangeSaveGameHomeEvent);
//     on<ChangePlayModeHomeEvent>(_onChangePlayModeHomeEvent);
//     on<ChangeBotSymbolHomeEvent>(_onChangeBotSymbolHomeEvent);
//     /// ==================================
//     on<StartGameHomeEvent>(_onStartGameHomeEvent);
//     on<TappedOnHomeEvent>(_onTappedOnHomeEvent);
//     on<BotTurnHomeEvent>(_onBotTurnHomeEvent);
//     on<RestartGameHomeEvent>(_onRestartGameHomeEvent);
//     on<ExitGameHomeEvent>(_onExitGameHomeEvent);
//     on<FinishAndRestartGameHomeEvent>(_onFinishAndRestartGameHomeEvent);
//     on<FinishAndExitGameHomeEvent>(_onFinishAndExitGameHomeEvent);
//     _settingSubscription = _settingBloc.stream.listen((settingState) {
//       add(ChangeGameModeHomeEvent(gameMode: settingState.gameMode));
//       add(ChangeSelectedSizeHomeEvent(selectedSize: settingState.selectedSize));
//       add(ChangeSaveGameHomeEvent(saveGame: settingState.saveGame));
//       add(ChangePlayModeHomeEvent(playMode: settingState.playMode));
//       add(ChangeBotSymbolHomeEvent(botSymbol: settingState.botSymbol));
//     });
//   }
//
//   /// Before HomeSetupState:
//   // Задача _onLoadMainEvent — получить список игроков и пар из БД
//   FutureOr<void> _onLoadHomeEvent(
//     LoadHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeInitialState) return;
//     emit(
//       HomeSetupState(
//         gameMode: _settingBloc.state.gameMode,
//         selectedSize: _settingBloc.state.selectedSize,
//         playMode: _settingBloc.state.playMode,
//         botSymbol: _settingBloc.state.botSymbol,
//       ),
//     );
//   }
//
//   /// In HomeSetupState:
//   // Задача _onChangeGameModeMainEvent — изменить режим игры
//   FutureOr<void> _onChangeGameModeHomeEvent(
//     ChangeGameModeHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeSetupState) return;
//     final currentState = state as HomeSetupState;
//     emit(currentState.copyWith(gameMode: event.gameMode));
//   }
//
//   // Задача _onChangeGridSizeMainEvent — изменить размер сетки
//   FutureOr<void> _onChangeSelectedSizeHomeEvent(
//     ChangeSelectedSizeHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeSetupState) return;
//     final currentState = state as HomeSetupState;
//     emit(currentState.copyWith(selectedSize: event.selectedSize));
//   }
//
//   // Задача _onChangePlayModeMainEvent — изменить режим игры
//   FutureOr<void> _onChangePlayModeHomeEvent(
//     ChangePlayModeHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeSetupState) return;
//     final currentState = state as HomeSetupState;
//     if (event.playMode == PlayMode.withPlayer) {
//       emit(
//         currentState.copyWith(playMode: PlayMode.withPlayer, botSymbol: null),
//       );
//       return;
//     }
//     emit(
//       currentState.copyWith(
//         playMode: PlayMode.withBot,
//         botSymbol: currentState.botSymbol ?? BotSymbol.x,
//       ),
//     );
//   }
//
//   // Задача _onChangeBotSymbolMainEvent — изменить ход бота
//   FutureOr<void> _onChangeBotSymbolHomeEvent(
//     ChangeBotSymbolHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeSetupState) return;
//     final currentState = state as HomeSetupState;
//     emit(currentState.copyWith(botSymbol: event.botSymbol));
//   }
//
//   // Задача _onChangeSaveGameMainEvent — изменить сохранение игры
//   FutureOr<void> _onChangeSaveGameHomeEvent(
//     ChangeSaveGameHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeSetupState) return;
//     final currentState = state as HomeSetupState;
//     emit(currentState.copyWith(saveGame: event.saveGame));
//   }
//
//   // Задача _onStartGameMainEvent — собрать данные и начать игру
//   FutureOr<void> _onStartGameHomeEvent(
//     StartGameHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     final startGridItems = GridItemsEntity.byMode(
//       mode: event.gameMode,
//       size: event.selectedSize,
//     );
//     final startGameState = GameStateEntity(
//       gameMode: event.gameMode,
//       permissibleBigGrid: List.filled(
//         startGridItems.bigGridItems.length,
//         Permission.permissible,
//       ),
//       saveGame: event.saveGame,
//     );
//
//     _emitPlaying(
//       emit: emit,
//       playerX: event.playerX ?? 'Player X',
//       playerO: event.playerO ?? 'Player O',
//       gridItems: startGridItems,
//       gameState: startGameState,
//       playMode: event.playMode,
//       botSymbol: event.botSymbol,
//     );
//   }
//
//   /// In HomePlayingState:
//   // Задача _onTappedOnMainEvent — сделать ход в игре
//   FutureOr<void> _onTappedOnHomeEvent(
//     TappedOnHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomePlayingState) return;
//     final currentState = state as HomePlayingState;
//     if (currentState.isBotTurn) return;
//
//     _applyMove(
//       currentState: currentState,
//       indexBig: event.indexOfBigGrid,
//       indexSmall: event.indexOfSmallGrid,
//       emit: emit,
//       scheduleBot: true,
//     );
//   }
//
//   /// Ход бота считается здесь и проходит через тот же [makeMoveHandler].
//   FutureOr<void> _onBotTurnHomeEvent(
//     BotTurnHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomePlayingState) return;
//     final currentState = state as HomePlayingState;
//     if (!currentState.isBotTurn) return;
//
//     final move = _ruleBasedBot.selectMove(
//       gridItems: currentState.gridItems,
//       gameState: currentState.gameState,
//     );
//
//     _applyMove(
//       currentState: currentState,
//       indexBig: move.indexBig,
//       indexSmall: move.indexSmall,
//       emit: emit,
//       scheduleBot: false,
//     );
//   }
//
//   // Задача _onRestartGameMainEvent — начать игру заново с предыдущими данными.
//   FutureOr<void> _onRestartGameHomeEvent(
//     RestartGameHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomePlayingState) return;
//     final currentState = state as HomePlayingState;
//     final gridItems = currentState.gridItems;
//     final gameState = currentState.gameState;
//
//     final updatedGridItems = GridItemsEntity.byMode(
//       mode: gameState.gameMode,
//       size: gridItems.smallGridCrossAxisCount,
//     );
//     final updatedGameState = gameState.copyWith(
//       currentSymbol: PlayerSymbol.x,
//       moveCount: 0,
//       permissibleBigGrid: List.filled(
//         gridItems.bigGridItems.length,
//         Permission.permissible,
//       ),
//     );
//     _emitPlaying(
//       emit: emit,
//       playerX: currentState.playerX,
//       playerO: currentState.playerO,
//       gridItems: updatedGridItems,
//       gameState: updatedGameState,
//       playMode: currentState.playMode,
//       botSymbol: currentState.botSymbol,
//     );
//   }
//
//   // Задача _onExitGameMainEvent — вернуть в начальное окно с предыдущими данными
//   FutureOr<void> _onExitGameHomeEvent(
//     ExitGameHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomePlayingState) return;
//     final currentState = state as HomePlayingState;
//     emit(
//       HomeSetupState(
//         gameMode: currentState.gameState.gameMode,
//         selectedSize: currentState.gridItems.selectedSize,
//         saveGame: currentState.gameState.saveGame,
//         playMode: currentState.playMode,
//         botSymbol: currentState.botSymbol,
//       ),
//     );
//   }
//
//   FutureOr<void> _onFinishAndRestartGameHomeEvent(
//     FinishAndRestartGameHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeFinishedState) return;
//     final currentState = state as HomeFinishedState;
//     if (currentState.gameState.saveGame == SaveGame.yes) {
//       await _mainRepository.createSession(
//         sessionName: currentState.sessionName,
//         playerX: currentState.playerX,
//         playerO: currentState.playerO,
//         winnerPlayer: currentState.winnerPlayer,
//         mode: currentState.gameState.gameMode,
//       );
//     }
//
//     final gridItems = currentState.gameGridItems;
//     final gameState = currentState.gameState;
//     final updatedGridItems = GridItemsEntity.byMode(
//       mode: gameState.gameMode,
//       size: gridItems.smallGridCrossAxisCount,
//     );
//     final updatedGameState = gameState.copyWith(
//       currentSymbol: PlayerSymbol.x,
//       moveCount: 0,
//       permissibleBigGrid: List.filled(
//         gridItems.bigGridItems.length,
//         Permission.permissible,
//       ),
//     );
//
//     _emitPlaying(
//       emit: emit,
//       playerX: currentState.playerX,
//       playerO: currentState.playerO,
//       gridItems: updatedGridItems,
//       gameState: updatedGameState,
//       playMode: currentState.playMode,
//       botSymbol: currentState.botSymbol,
//     );
//   }
//
//   FutureOr<void> _onFinishAndExitGameHomeEvent(
//     FinishAndExitGameHomeEvent event,
//     Emitter<HomeState> emit,
//   ) async {
//     if (state is! HomeFinishedState) return;
//     final currentState = state as HomeFinishedState;
//     if (currentState.gameState.saveGame == SaveGame.yes) {
//       await _mainRepository.createSession(
//         sessionName: currentState.sessionName,
//         playerX: currentState.playerX,
//         playerO: currentState.playerO,
//         winnerPlayer: currentState.winnerPlayer,
//         mode: currentState.gameState.gameMode,
//       );
//     }
//     emit(
//       HomeSetupState(
//         gameMode: currentState.gameState.gameMode,
//         selectedSize: currentState.gameGridItems.selectedSize,
//         saveGame: currentState.gameState.saveGame,
//         playMode: currentState.playMode,
//         botSymbol: currentState.botSymbol,
//       ),
//     );
//   }
//
//   void _emitPlaying({
//     required Emitter<HomeState> emit,
//     required String playerX,
//     required String playerO,
//     required GridItemsEntity gridItems,
//     required GameStateEntity gameState,
//     required PlayMode playMode,
//     required BotSymbol? botSymbol,
//   }) {
//     final normalizedBotSymbol = switch (playMode) {
//       PlayMode.withPlayer => null,
//       PlayMode.withBot => botSymbol ?? BotSymbol.x,
//     };
//     final playing = HomePlayingState(
//       playerX: playerX,
//       playerO: playerO,
//       gridItems: gridItems,
//       gameState: gameState,
//       playMode: playMode,
//       botSymbol: normalizedBotSymbol,
//     );
//     emit(playing);
//     _scheduleBotTurn(playing);
//   }
//
//   void _applyMove({
//     required HomePlayingState currentState,
//     required int indexBig,
//     required int indexSmall,
//     required Emitter<HomeState> emit,
//     required bool scheduleBot,
//   }) {
//     final result = makeMoveHandler(
//       gameState: currentState.gameState,
//       gridItems: currentState.gridItems,
//       indexBig: indexBig,
//       indexSmall: indexSmall,
//     );
//
//     switch (result) {
//       case MoveInvalid():
//         return;
//       case MoveSuccessful(:final gridItems, :final gameState):
//         final next = currentState.copyWith(
//           gridItems: gridItems,
//           gameState: gameState,
//         );
//         emit(next);
//         if (scheduleBot) _scheduleBotTurn(next);
//       case MoveFinished(:final gridItems, :final gameState, :final gameResult):
//         emit(
//           HomeFinishedState(
//             playerX: currentState.playerX,
//             playerO: currentState.playerO,
//             gameState: gameState,
//             gameGridItems: gridItems,
//             winnerPlayer: gameResult,
//             sessionName: '${currentState.playerX} vs ${currentState.playerO}',
//             playMode: currentState.playMode,
//             botSymbol: currentState.botSymbol,
//           ),
//         );
//     }
//   }
//
//   /// Ставит ход бота в очередь только если сейчас его очередь и партия идёт.
//   void _scheduleBotTurn(HomePlayingState playing) {
//     if (!playing.isBotTurn) return;
//     add(BotTurnHomeEvent());
//   }
//
//   @override
//   Future<void> close() {
//     _settingSubscription.cancel();
//     return super.close();
//   }
// }
