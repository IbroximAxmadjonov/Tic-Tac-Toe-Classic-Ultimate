import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/main_repository.dart';

part 'home_finished_event.dart';
part 'home_finished_state.dart';

class HomeFinishedBloc extends Bloc<HomeFinishedEvent, HomeFinishedState> {
  final MainRepository _mainRepository;
  HomeFinishedBloc(super.initialState, {required this._mainRepository}) {
    on<FinishGameHomeFinishedEvent>(_onFinishGameHomeFinishedEvent);
  }

  FutureOr<void> _onFinishGameHomeFinishedEvent(
    FinishGameHomeFinishedEvent event,
    Emitter<HomeFinishedState> emit,
  ) async {
    if (state.gameState.saveGame == SaveGame.yes) {
      await _mainRepository.createSession(
        sessionName: state.sessionName,
        playerX: state.playerX,
        playerO: state.playerO,
        winnerPlayer: state.winnerPlayer,
        mode: state.gameState.gameMode,
      );
    }
  }
}

// Пример реализации с использованием Cubit
// class HomeFinishedCubit extends Cubit<HomeFinishedState> {
//   final MainRepository _mainRepository;
//   HomeFinishedCubit(super.initialState, {required this._mainRepository});
//
//   FutureOr<void> finishGame() async {
//     if (state.gameState.saveGame == SaveGame.yes) {
//       await _mainRepository.createSession(
//         sessionName: state.sessionName,
//         playerX: state.playerX,
//         playerO: state.playerO,
//         winnerPlayer: state.winnerPlayer,
//         mode: state.gameState.gameMode,
//       );
//     }
//   }
// }
