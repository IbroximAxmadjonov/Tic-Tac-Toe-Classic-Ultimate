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

  HomePlayingBloc(super.initialState, {required this._ruleBasedBot}) {
    on<OnTappedHomePlayingEvent>(_onTappedHomePlayingEvent);
    on<BotTurnHomeEvent>(_onBotTurnHomeEvent);
    on<CanselHomePlayingEvent>(_onCanselHomePlayingEvent);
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
    );
    _applyMove(
      state: state,
      indexBig: move.indexBig,
      indexSmall: move.indexSmall,
      emit: emit,
      scheduleBot: false,
    );
  }

  FutureOr<void> _onCanselHomePlayingEvent(
    CanselHomePlayingEvent event,
    Emitter<HomePlayingState> emit,
  ) async {
    final toSetup = state.gameState.copyWith(gameStatus: GameStatus.setup);
    emit(state.copyWith(gameState: toSetup));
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
  void _scheduleBotTurn(HomePlayingState playing) {
    if (!playing.isBotTurn) return;
    Duration(seconds: 1);
    add(BotTurnHomeEvent());
  }
}
