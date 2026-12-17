part of 'sessions_bloc.dart';

abstract class SessionsEvent extends Equatable {}

class SessionsUpdatedEvent extends SessionsEvent {
  final List<GameSessionEntity> sessions;

  SessionsUpdatedEvent({required this.sessions});

  @override
  List<Object?> get props => [sessions];
}

class RenameSessionEvent extends SessionsEvent {
  final int sessionId;
  final String newName;

  RenameSessionEvent({required this.sessionId, required this.newName});

  @override
  List<Object?> get props => [sessionId, newName];
}

class RenamePlayerEvent extends SessionsEvent {
  final int sessionId;
  final PlayerSymbol playerSymbol;
  final String newName;

  RenamePlayerEvent({
    required this.sessionId,
    required this.playerSymbol,
    required this.newName,
  });

  @override
  List<Object?> get props => [sessionId, playerSymbol, newName];
}

class UpdateSessionEvent extends SessionsEvent {
  final GameSessionEntity session;

  UpdateSessionEvent({required this.session});

  @override
  List<Object?> get props => [session];
}

/// Удаляет сессию из БД и обновляет список.
class DeleteSessionEvent extends SessionsEvent {
  final int sessionId;

  DeleteSessionEvent({required this.sessionId});

  @override
  List<Object?> get props => [sessionId];
}

/// Получает конкретную сессию по ID.
class GetSessionEvent extends SessionsEvent {
  final int sessionId;

  GetSessionEvent({required this.sessionId});

  @override
  List<Object?> get props => [sessionId];
}
