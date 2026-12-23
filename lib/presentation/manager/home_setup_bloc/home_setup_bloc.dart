import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/constants/initial_state.dart';
import '../setting_bloc/setting_bloc.dart';

part 'home_setup_event.dart';
part 'home_setup_state.dart';

class HomeSetupBloc extends Bloc<HomeSetupEvent, HomeSetupState> {
  final SettingBloc _settingBloc;
  late final StreamSubscription<SettingState> _settingSubscription;

  HomeSetupBloc({required this._settingBloc}) : super(HomeSetupState()) {
    on<LoadHomeSetupEvent>((event, emit) {
      emit(
        state.copyWith(
          gameMode: _settingBloc.state.gameMode,
          selectedSize: _settingBloc.state.selectedSize,
          saveGame: _settingBloc.state.saveGame,
          playMode: _settingBloc.state.playMode,
          botSymbol: _settingBloc.state.botSymbol,
        ),
      );
    });
    on<ResumeToHomeSetupEvent>((event, emit) {
      emit(
        state.copyWith(
          gameMode: event.gameMode,
          selectedSize: event.selectedSize,
          saveGame: event.saveGame,
          playMode: event.playMode,
          botSymbol: event.botSymbol,
        ),
      );
    });
    on<ChangeGameModeHomeSetupEvent>((event, emit) {
      emit(state.copyWith(gameMode: event.gameMode));
    });
    on<ChangeSelectedSizeHomeSetupEvent>((event, emit) {
      emit(state.copyWith(selectedSize: event.selectedSize));
    });
    on<ChangeSaveGameHomeSetupEvent>((event, emit) {
      emit(state.copyWith(saveGame: event.saveGame));
    });
    on<ChangePlayModeHomeSetupEvent>((event, emit) {
      if (event.playMode == PlayMode.withPlayer) {
        emit(
          state.copyWith(playMode: PlayMode.withPlayer, botSymbol: null),
        );
        return;
      }
      emit(
        state.copyWith(
          playMode: PlayMode.withBot,
          botSymbol: state.botSymbol ?? PlayerSymbol.x,
        ),
      );
    });
    on<ChangeBotSymbolHomeSetupEvent>((event, emit) {
      if (state.playMode != PlayMode.withBot) return;
      emit(state.copyWith(playMode: PlayMode.withBot, botSymbol: event.botSymbol));
    });
    _settingSubscription = _settingBloc.stream.listen((event) {
      add(ChangeGameModeHomeSetupEvent(gameMode: event.gameMode));
      add(ChangeSelectedSizeHomeSetupEvent(selectedSize: event.selectedSize));
      add(ChangeSaveGameHomeSetupEvent(saveGame: event.saveGame));
      add(ChangePlayModeHomeSetupEvent(playMode: event.playMode));
      add(ChangeBotSymbolHomeSetupEvent(botSymbol: event.botSymbol));
    });
  }

  @override
  Future<void> close() {
    _settingSubscription.cancel();
    return super.close();
  }
}
