import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/bot/rule_based_bot/rule_based_bot.dart';
import '../../../domain/constants/enums.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/handlers/make_move_handler.dart';
import '../../../domain/results/make_move_results.dart';

part 'home_playing_event.dart';
part 'home_playing_state.dart';

class HomePlayingBloc extends Bloc<HomePlayingEvent, HomePlayingState> {
  final RuleBasedBot _ruleBasedBot;

  HomePlayingBloc({
    required GameConfigEntity gameConfig,
    required this._ruleBasedBot,
  }) : super(_buildInitialState(gameConfig)) {
    on<StartHomePlayingEvent>(_onStartHomePlayingEvent);
    on<OnTappedHomePlayingEvent>(_onTappedHomePlayingEvent);
    on<BotTurnHomeEvent>(_onBotTurnHomeEvent);
    on<ExitHomePlayingEvent>(_onExitHomePlayingEvent);
    on<RestartHomePlayingEvent>(_onRestartHomePlayingEvent);
  }
  FutureOr<void> _onStartHomePlayingEvent(
    StartHomePlayingEvent event,
    Emitter<HomePlayingState> emit,
  ) async {
    _scheduleBotTurn(state);
  }

  FutureOr<void> _onTappedHomePlayingEvent(
    OnTappedHomePlayingEvent event,
    Emitter<HomePlayingState> emit,
  ) async {
    if (state.isBotTurn) return;

    _applyMove(
      state: state,
      indexBig: event.indexOfBigGrid,
      indexSmall: event.indexOfSmallGrid,
      emit: emit,
      scheduleBot: true,
    );
  }

  FutureOr<void> _onBotTurnHomeEvent(
    BotTurnHomeEvent event,
    Emitter<HomePlayingState> emit,
  ) async {
    if (!state.isBotTurn) return;

    final move = _ruleBasedBot.selectMove(
      gridItems: state.gridItems,
      gameState: state.gameState,
      gameMode: state.gameConfig.gameMode,
    );
    _applyMove(
      state: state,
      indexBig: move.indexBig,
      indexSmall: move.indexSmall,
      emit: emit,
      scheduleBot: false,
    );
  }

  FutureOr<void> _onExitHomePlayingEvent(
    ExitHomePlayingEvent event,
    Emitter<HomePlayingState> emit,
  ) {
    emit(state.copyWith(gameState: state.gameState.copyWith(moveCount: -1)));
  }

  FutureOr<void> _onRestartHomePlayingEvent(
    RestartHomePlayingEvent event,
    Emitter<HomePlayingState> emit,
  ) {
    final gridItems = state.gridItems;
    final gameConfig = state.gameConfig;

    final updatedGridItems = GridItemsEntity.byMode(
      mode: gameConfig.gameMode,
      size: gridItems.smallGridCrossAxisCount,
    );
    final updatedGameState = GameStateEntity.initial(
      gridItems.bigGridItems.length,
    );
    final restart = state.copyWith(
      gridItems: updatedGridItems,
      gameState: updatedGameState,
    );

    emit(restart);
    _scheduleBotTurn(restart);
  }

  void _applyMove({
    required HomePlayingState state,
    required int indexBig,
    required int indexSmall,
    required Emitter<HomePlayingState> emit,
    required bool scheduleBot,
  }) {
    final result = makeMoveHandler(
      gameState: state.gameState,
      gridItems: state.gridItems,
      indexBig: indexBig,
      indexSmall: indexSmall,
    );

    switch (result) {
      case MoveInvalid():
        return;
      case MoveSuccessful(:final gridItems, :final gameState):
        final next = state.copyWith(gridItems: gridItems, gameState: gameState);
        emit(next);
        if (scheduleBot) _scheduleBotTurn(next);
      case MoveFinished(:final gridItems, :final gameState, :final gameResult):
        emit(
          state.copyWith(
            gridItems: gridItems,
            gameState: gameState,
            gameResult: gameResult,
          ),
        );
    }
  }

  /// Ставит ход бота в очередь только если сейчас его очередь и партия идёт.
  void _scheduleBotTurn(HomePlayingState playing) async {
    if (!playing.isBotTurn) return;
    await Future.delayed(Duration(seconds: 1));
    add(BotTurnHomeEvent());
  }

  static HomePlayingState _buildInitialState(GameConfigEntity config) {
    final gridItems = GridItemsEntity.byMode(
      mode: config.gameMode,
      size: config.boardSize,
    );
    final normalizedConfig = config.playMode == PlayMode.withPlayer
        ? config.copyWith(
            botSymbol: null,
          ) // если copyWith поддерживает сброс в null
        : config;
    // final normalizedBotSymbol = switch (config.playMode) {
    //   PlayMode.withPlayer => null,
    //   PlayMode.withBot => config.botSymbol ?? PlayerSymbol.x,
    // };
    return HomePlayingState(
      gridItems: gridItems,
      gameState: GameStateEntity.initial(gridItems.bigGridItems.length),
      gameConfig: normalizedConfig,
    );
  }
}
