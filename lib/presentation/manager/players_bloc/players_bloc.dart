import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/main_repository.dart';

part 'players_event.dart';

part 'players_state.dart';

class PlayersBloc extends Bloc<PlayersEvent, PlayersState> {
  final MainRepository _mainRepository;

  late final StreamSubscription<List<PlayerEntity>> _playersSubscription;
  static final Completer<List<PlayerEntity>> _playersCompleter =
      Completer<List<PlayerEntity>>();

  PlayersBloc({required this._mainRepository})
    : super(PlayersState(playersList: [])) {
    on<PlayersUpdatedEvent>(_onPlayersUpdatedEvent);
    on<RenamePlayerEvent>(_onRenamePlayerEvent);
    on<DeletePlayerEvent>(_onDeletePlayerEvent);
    on<GetPlayerEvent>(_onGetPlayerEvent);
    on<LoadPlayerPairsEvent>(_onLoadPlayerPairsEvent);
    on<LoadSessionsForPairEvent>(_onLoadSessionsForPairEvent);
    _playersSubscription = _mainRepository.watchPlayersByRanking().listen((players) {
      if (!_playersCompleter.isCompleted) {
        _playersCompleter.complete(players);
      }
      add(PlayersUpdatedEvent(players: players));
    });
  }

  FutureOr<void> _onPlayersUpdatedEvent(
    PlayersUpdatedEvent event,
    Emitter<PlayersState> emit,
  ) {
    emit(state.copyWith(playersList: event.players));
  }

  FutureOr<void> _onRenamePlayerEvent(
    RenamePlayerEvent event,
    Emitter<PlayersState> emit,
  ) async {
    await _mainRepository.renamePlayer(
      playerId: event.playerId,
      newName: event.newName,
    );
  }

  FutureOr<void> _onDeletePlayerEvent(
    DeletePlayerEvent event,
    Emitter<PlayersState> emit,
  ) async {
    await _mainRepository.deletePlayer(event.playerId);
    // final updatedPairs = await _mainRepository.getPlayerPairs();

    // if (state is HomeSetupState) {
    //   final currentState = state as HomeSetupState;
    //   emit(
    //     currentState.copyWith(
    //       players: updatedPlayers,
    //       playerPairs: updatedPairs,
    //       clearPlayerX: currentState.selectedPlayerX?.id == event.playerId,
    //       clearPlayerO: currentState.selectedPlayerO?.id == event.playerId,
    //     ),
    //   );
    // }
  }

  FutureOr<void> _onGetPlayerEvent(
    GetPlayerEvent event,
    Emitter<PlayersState> emit,
  ) async {
    await _mainRepository.getPlayer(event.playerId);
    // Пока не знаю где использвать возмоножно уберу _onGetPlayerMainEvent
  }

  FutureOr<void> _onLoadPlayerPairsEvent(
    LoadPlayerPairsEvent event,
    Emitter<PlayersState> emit,
  ) async {
    // final pairs = await _mainRepository.getPlayerPairs();
    // if (state is HomeSetupState) {
    //   final currentState = state as HomeSetupState;
    //   emit(currentState.copyWith(playerPairs: pairs));
    // }
  }

  FutureOr<void> _onLoadSessionsForPairEvent(
    LoadSessionsForPairEvent event,
    Emitter<PlayersState> emit,
  ) async {
    // final sessions = await _mainRepository.getSessionsForPair(event.pairId);
    // if (state is HomeSetupState) {
    //   final currentState = state as HomeSetupState;
    //   emit(currentState.copyWith(selectedPairSessions: sessions));
    // }
  }

  @override
  Future<void> close() async {
    await _playersSubscription.cancel();
    return super.close();
  }
}
