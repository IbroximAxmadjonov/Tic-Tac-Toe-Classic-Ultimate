part of 'sessions_bloc.dart';

class SessionsState extends Equatable {
  final List<GameSessionEntity> sessionsList;

  const SessionsState({required this.sessionsList});

  SessionsState copyWith({
    List<GameSessionEntity>? sessionsList,
  }) {
    return SessionsState(
      sessionsList: sessionsList ?? this.sessionsList,
    );
  }

  @override
  List<Object?> get props => [sessionsList];
}
