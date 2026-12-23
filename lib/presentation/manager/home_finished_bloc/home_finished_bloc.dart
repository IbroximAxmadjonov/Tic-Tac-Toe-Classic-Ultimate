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
  HomeFinishedBloc({
    required FinishGameConfigEntity config,
    required this._mainRepository,
  }) : super(
         HomeFinishedState(
           sessionName:
               '${config.gameConfig.playerX} vs ${config.gameConfig.playerO}',
           winnerPlayer: config.winnerPlayer,
           gameState: config.gameState,
           gameGridItems: config.gridItems,
           gameConfig: config.gameConfig,
         ),
       ) {
    on<SaveSessionHomeFinishedEvent>(_onSaveSessionHomeFinishedEvent);
  }

  FutureOr<void> _onSaveSessionHomeFinishedEvent(
      SaveSessionHomeFinishedEvent event,
    Emitter<HomeFinishedState> emit,
  ) async {
    if (state.gameConfig.saveGame == SaveGame.yes) {
      await _mainRepository.createSession(
        sessionName: state.sessionName,
        playerX: state.gameConfig.playerX,
        playerO: state.gameConfig.playerO,
        winnerPlayer: state.winnerPlayer,
        mode: state.gameConfig.gameMode,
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
