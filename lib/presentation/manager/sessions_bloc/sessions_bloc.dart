import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/main_repository.dart';

part 'sessions_event.dart';

part 'sessions_state.dart';

class SessionsBloc extends Bloc<SessionsEvent, SessionsState> {
  final MainRepository _mainRepository;

  late final StreamSubscription<List<GameSessionEntity>> _sessionsSubscription;
  static final Completer<List<GameSessionEntity>> _sessionsCompleter =
      Completer<List<GameSessionEntity>>();

  SessionsBloc({required this._mainRepository})
    : super(SessionsState(sessionsList: [])) {
    on<SessionsUpdatedEvent>(_onSessionsUpdatedEvent);
    on<RenameSessionEvent>(_onRenameSessionEvent);
    on<RenamePlayerEvent>(_onRenamePlayerEvent);
    on<UpdateSessionEvent>(_onUpdateSessionEvent);
    on<DeleteSessionEvent>(_onDeleteSessionEvent);
    on<GetSessionEvent>(_onGetSessionEvent);
    _sessionsSubscription = _mainRepository.watchSessions().listen((event) {
      if (!_sessionsCompleter.isCompleted) {
        _sessionsCompleter.complete(event);
      }
      add(SessionsUpdatedEvent(sessions: event));
    });
  }

  FutureOr<void> _onSessionsUpdatedEvent(
    SessionsUpdatedEvent event,
    Emitter<SessionsState> emit,
  ) {
    emit(state.copyWith(sessionsList: event.sessions));
  }

  FutureOr<void> _onRenameSessionEvent(
    RenameSessionEvent event,
    Emitter<SessionsState> emit,
  ) async {
    await _mainRepository.renameSession(
      sessionId: event.sessionId,
      newName: event.newName,
    );
  }

  FutureOr<void> _onRenamePlayerEvent(
    RenamePlayerEvent event,
    Emitter<SessionsState> emit,
  ) async {
    await _mainRepository.renamePlayer(
      sessionId: event.sessionId,
      playerSymbol: event.playerSymbol,
      newName: event.newName,
    );
  }

  FutureOr<void> _onUpdateSessionEvent(
    UpdateSessionEvent event,
    Emitter<SessionsState> emit,
  ) async {
    await _mainRepository.updateSession(session: event.session);
  }

  FutureOr<void> _onDeleteSessionEvent(
    DeleteSessionEvent event,
    Emitter<SessionsState> emit,
  ) async {
    await _mainRepository.deleteSession(event.sessionId);
  }

  FutureOr<void> _onGetSessionEvent(
    GetSessionEvent event,
    Emitter<SessionsState> emit,
  ) async {
    // final session = _mainRepository..getSession(event.sessionId);
  }

  @override
  Future<void> close() async {
    await _sessionsSubscription.cancel();
    return super.close();
  }
}
