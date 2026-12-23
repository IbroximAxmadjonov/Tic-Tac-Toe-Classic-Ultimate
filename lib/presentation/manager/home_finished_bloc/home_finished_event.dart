part of 'home_finished_bloc.dart';

sealed class HomeFinishedEvent extends Equatable {}

// class RestartHomeFinishedEvent extends HomeFinishedEvent {
//   @override
//   List<Object?> get props => [];
// }
//
// class ExitHomeFinishedEvent extends HomeFinishedEvent {
//   @override
//   List<Object?> get props => [];
// }

class SaveSessionHomeFinishedEvent extends HomeFinishedEvent {
  @override
  List<Object?> get props => [];
}
