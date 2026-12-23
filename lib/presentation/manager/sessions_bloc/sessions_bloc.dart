import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/main_repository.dart';

part 'sessions_event.dart';
part 'sessions_state.dart';

class SessionsBloc extends Bloc<SessionsEvent, SessionsState> {
  final MainRepository _mainRepository;

  late final StreamSubscription<List<GameSessionEntity>> _sessionsSubscription;
  // static final Completer<List<GameSessionEntity>> _sessionsCompleter =
  //     Completer<List<GameSessionEntity>>();

  SessionsBloc({required this._mainRepository})
    : super(SessionsState(sessionsList: [])) {
    on<LoadSessionsEvent>(_onLoadSessionsEvent);
    on<UpdateSessionEvent>(_onUpdateSessionEvent);
    on<DeleteSessionEvent>(_onDeleteSessionEvent);
    _sessionsSubscription = _mainRepository.watchSessions().listen((event) {
      // if (!_sessionsCompleter.isCompleted) {
      //   _sessionsCompleter.complete(event);
      // }
      add(LoadSessionsEvent(sessions: event));
    });
  }

  FutureOr<void> _onLoadSessionsEvent(
    LoadSessionsEvent event,
    Emitter<SessionsState> emit,
  ) {
    emit(state.copyWith(sessionsList: event.sessions));
  }

  FutureOr<void> _onUpdateSessionEvent(
    UpdateSessionEvent event,
    Emitter<SessionsState> emit,
  ) async {
    await _mainRepository.updateSession(
      sessionId: event.sessionId,
      sessionName: event.sessionName,
      playerX: event.playerX,
      playerO: event.playerO,
    );
  }

  FutureOr<void> _onDeleteSessionEvent(
    DeleteSessionEvent event,
    Emitter<SessionsState> emit,
  ) async {
    await _mainRepository.deleteSession(event.sessionId);
  }

  @override
  Future<void> close() async {
    await _sessionsSubscription.cancel();
    return super.close();
  }
}
