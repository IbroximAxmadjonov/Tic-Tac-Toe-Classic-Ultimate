part of 'home_playing_bloc.dart';

abstract class HomePlayingEvent extends Equatable {}

class OnTappedHomePlayingEvent extends HomePlayingEvent {
  final int indexOfBigGrid;
  final int indexOfSmallGrid;

  OnTappedHomePlayingEvent({
    required this.indexOfBigGrid,
    required this.indexOfSmallGrid,
  });

  @override
  List<Object?> get props => [indexOfBigGrid, indexOfSmallGrid];
}

/// Ход бота. Отдельное событие, чтобы повторно не запускать пользовательский tap.
class BotTurnHomeEvent extends HomePlayingEvent {
  @override
  List<Object?> get props => [];
}

class CanselHomePlayingEvent extends HomePlayingEvent {
  @override
  List<Object?> get props => [];
}


