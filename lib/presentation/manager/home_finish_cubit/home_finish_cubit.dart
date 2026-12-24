import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/main_repository.dart';

part 'home_finish_state.dart';

class HomeFinishCubit extends Cubit<HomeFinishState> {
  final MainRepository _mainRepository;
  HomeFinishCubit({
    required FinishGameConfigEntity config,
    required this._mainRepository,
  }) : super(_initialState(config));

  static HomeFinishState _initialState(FinishGameConfigEntity config) {
    return HomeFinishState(
      sessionName:
          '${config.gameConfig.playerX} vs ${config.gameConfig.playerO}',
      winnerPlayer: config.winnerPlayer,
      gameState: config.gameState,
      gameGridItems: config.gridItems,
      gameConfig: config.gameConfig,
    );
  }

  FutureOr<void> createSession() async {
    if (state.gameState.isFinished &&
        state.gameConfig.saveGame == SaveGame.yes) {
      await _mainRepository.createSession(
        sessionName: state.sessionName,
        playerX: state.gameConfig.playerX,
        playerO: state.gameConfig.playerO,
        winnerPlayer: state.winnerPlayer,
        gameMode: state.gameConfig.gameMode,
        playMode: state.gameConfig.playMode,
      );
    }
  }
}
