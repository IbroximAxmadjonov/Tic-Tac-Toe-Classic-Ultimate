part of 'sessions_bloc.dart';

abstract class SessionsEvent extends Equatable {}

class LoadSessionsEvent extends SessionsEvent {
  final List<GameSessionEntity> sessions;

  LoadSessionsEvent({required this.sessions});

  @override
  List<Object?> get props => [sessions];
}

class UpdateSessionEvent extends SessionsEvent {
  final int sessionId;
  final String sessionName;
  final String playerX;
  final String playerO;

  UpdateSessionEvent({
    required this.sessionId,
    required this.sessionName,
    required this.playerX,
    required this.playerO,
  });

  @override
  List<Object?> get props => [sessionId, sessionName, playerX, playerO];
}

/// Удаляет сессию из БД и обновляет список.
class DeleteSessionEvent extends SessionsEvent {
  final int sessionId;

  DeleteSessionEvent({required this.sessionId});

  @override
  List<Object?> get props => [sessionId];
}
