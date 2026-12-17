import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/domain/results/make_move_results.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/handlers/make_move_handler.dart';
import '../../../domain/repositories/main_repository.dart';
import '../../../utils/errors/app_debug_print.dart';
import '../setting_bloc/setting_bloc.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MainRepository _mainRepository;
  final SettingBloc _settingBloc;
  late final StreamSubscription<SettingState> _settingSubscription;

  HomeBloc({required this._mainRepository, required this._settingBloc})
    : super(HomeInitialState()) {
    on<LoadHomeEvent>(_onLoadHomeEvent);
    on<ChangeGameModeHomeEvent>(_onChangeGameModeHomeEvent);
    on<ChangeSelectedSizeHomeEvent>(_onChangeSelectedSizeHomeEvent);
    on<ChangeSaveGameHomeEvent>(_onChangeSaveGameHomeEvent);
    on<StartGameHomeEvent>(_onStartGameHomeEvent);
    on<TappedOnHomeEvent>(_onTappedOnHomeEvent);
    on<RestartGameHomeEvent>(_onRestartGameHomeEvent);
    on<ExitGameHomeEvent>(_onExitGameHomeEvent);
    on<FinishAndRestartGameHomeEvent>(_onFinishAndRestartGameHomeEvent);
    on<FinishAndExitGameHomeEvent>(_onFinishAndExitGameHomeEvent);
    _settingSubscription = _settingBloc.stream.listen((state) {
      add(ChangeGameModeHomeEvent(gameMode: state.gameMode));
      add(ChangeSelectedSizeHomeEvent(selectedSize: state.selectedSize));
      add(ChangeSaveGameHomeEvent(saveGame: state.saveGame));
    });
  }

  /// Before HomeSetupState:
  // Задача _onLoadMainEvent — получить список игроков и пар из БД
  FutureOr<void> _onLoadHomeEvent(
    LoadHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeInitialState) return;
    emit(
      HomeSetupState(
        gameMode: _settingBloc.state.gameMode,
        selectedSize: _settingBloc.state.selectedSize,
      ),
    );
  }

  /// In HomeSetupState:
  // Задача _onChangeGameModeMainEvent — изменить режим игры
  FutureOr<void> _onChangeGameModeHomeEvent(
    ChangeGameModeHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeSetupState) return;
    final currentState = state as HomeSetupState;
    emit(currentState.copyWith(gameMode: event.gameMode));
    appDebugPrint(
      e: currentState.toString(),
      stackTrace: StackTrace.fromString(''),
      from: '_onChangeGameModeMainEvent',
    );
  }

  // Задача _onChangeGridSizeMainEvent — изменить размер сетки
  FutureOr<void> _onChangeSelectedSizeHomeEvent(
    ChangeSelectedSizeHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeSetupState) return;
    final currentState = state as HomeSetupState;
    emit(currentState.copyWith(selectedSize: event.selectedSize));
    appDebugPrint(
      e: currentState.toString(),
      stackTrace: StackTrace.fromString(''),
      from: '_onChangeGridSizeMainEvent',
    );
  }

  // Задача _onChangeSaveGameMainEvent — изменить сохранение игры
  FutureOr<void> _onChangeSaveGameHomeEvent(
    ChangeSaveGameHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeSetupState) return;
    final currentState = state as HomeSetupState;
    emit(currentState.copyWith(saveGame: event.saveGame));
    appDebugPrint(
      e: currentState.toString(),
      stackTrace: StackTrace.fromString(''),
      from: '_onChangeSaveGameMainEvent',
    );
  }

  // Задача _onStartGameMainEvent — собрать данные и начать игру
  FutureOr<void> _onStartGameHomeEvent(
    StartGameHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    final startGridItems = GridItemsEntity.byMode(
      mode: event.gameMode,
      size: event.selectedSize,
    );
    final startGameState = GameStateEntity(
      gameMode: event.gameMode,
      permissibleBigGrid: List.filled(
        startGridItems.bigGridItems.length,
        Permission.permissible,
      ),
      saveGame: event.saveGame,
    );

    emit(
      HomePlayingState(
        playerX: event.playerX ?? 'Player X',
        playerO: event.playerO ?? 'Player O',
        gridItems: startGridItems,
        gameState: startGameState,
        sessionName: '${event.playerX} vs ${event.playerO}',
      ),
    );
  }

  /// In HomePlayingState:
  // Задача _onTappedOnMainEvent — сделать ход в игре
  FutureOr<void> _onTappedOnHomeEvent(
    TappedOnHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    final currentState = state as HomePlayingState;

    final result = makeMoveHandler(
      gameState: currentState.gameState,
      gridItems: currentState.gridItems,
      indexBig: event.indexOfBigGrid,
      indexSmall: event.indexOfSmallGrid,
    );

    if (result is MoveInvalid) return;
    if (result is MoveSuccessful) {
      // Публикуем обновлённое состояние игры.
      emit(
        currentState.copyWith(
          gridItems: result.gridItems,
          gameState: result.gameState,
        ),
      );
      return;
    }
    if (result is MoveFinished) {
      emit(
        HomeFinishedState(
          playerX: currentState.playerX,
          playerO: currentState.playerO,
          gameState: result.gameState,
          gameGridItems: result.gridItems,
          winnerPlayer: result.gameResult,
          sessionName: currentState.sessionName,
        ),
      );
      return;
    }
  }

  // Задача _onRestartGameMainEvent — начать игру заново с предыдущими данными.
  FutureOr<void> _onRestartGameHomeEvent(
    RestartGameHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomePlayingState) return;
    final currentState = state as HomePlayingState;
    final gridItems = currentState.gridItems;
    final gameState = currentState.gameState;

    final updatedGridItems = GridItemsEntity.byMode(
      mode: gameState.gameMode,
      size: gridItems.smallGridCrossAxisCount,
    );
    final updatedGameState = gameState.copyWith(
      currentSymbol: PlayerSymbol.x,
      moveCount: 0,
      permissibleBigGrid: List.filled(
        gridItems.bigGridItems.length,
        Permission.permissible,
      ),
    );
    emit(
      HomePlayingState(
        playerX: currentState.playerX,
        playerO: currentState.playerO,
        gridItems: updatedGridItems,
        gameState: updatedGameState,
        sessionName: currentState.sessionName,
      ),
    );
  }

  // Задача _onExitGameMainEvent — вернуть в начальное окно с предыдущими данными
  FutureOr<void> _onExitGameHomeEvent(
    ExitGameHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomePlayingState) return;
    final currentState = state as HomePlayingState;
    emit(
      HomeSetupState(
        gameMode: currentState.gameState.gameMode,
        selectedSize: _settingBloc.state.selectedSize,
        saveGame: currentState.gameState.saveGame,
      ),
    );
  }

  FutureOr<void> _onFinishAndRestartGameHomeEvent(
    FinishAndRestartGameHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeFinishedState) return;
    final currentState = state as HomeFinishedState;
    if (currentState.gameState.saveGame == SaveGame.yes) {
      await _mainRepository.createSession(
        sessionName: currentState.sessionName,
        playerX: currentState.playerX,
        playerO: currentState.playerO,
        winnerPlayer: currentState.winnerPlayer,
        mode: currentState.gameState.gameMode,
      );
    }

    final gridItems = currentState.gameGridItems;
    final gameState = currentState.gameState;
    final updatedGridItems = GridItemsEntity.byMode(
      mode: gameState.gameMode,
      size: gridItems.smallGridCrossAxisCount,
    );
    final updatedGameState = gameState.copyWith(
      currentSymbol: PlayerSymbol.x,
      moveCount: 0,
      permissibleBigGrid: List.filled(
        gridItems.bigGridItems.length,
        Permission.permissible,
      ),
    );

    emit(
      HomePlayingState(
        playerX: currentState.playerX,
        playerO: currentState.playerO,
        gridItems: updatedGridItems,
        gameState: updatedGameState,
        sessionName: currentState.sessionName,
      ),
    );
  }

  FutureOr<void> _onFinishAndExitGameHomeEvent(
    FinishAndExitGameHomeEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (state is! HomeFinishedState) return;
    final currentState = state as HomeFinishedState;
    if (currentState.gameState.saveGame == SaveGame.yes) {
      await _mainRepository.createSession(
        sessionName: currentState.sessionName,
        playerX: currentState.playerX,
        playerO: currentState.playerO,
        winnerPlayer: currentState.winnerPlayer,
        mode: currentState.gameState.gameMode,
      );
    }
    emit(
      HomeSetupState(
        gameMode: currentState.gameState.gameMode,
        selectedSize: _settingBloc.state.selectedSize,
        saveGame: currentState.gameState.saveGame,
      ),
    );
  }

  @override
  Future<void> close() {
    _settingSubscription.cancel();
    return super.close();
  }
}
