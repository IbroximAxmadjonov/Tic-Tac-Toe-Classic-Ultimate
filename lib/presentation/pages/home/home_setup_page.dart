import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tic_tac_toe/generated/slang/slang.g.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/entities/entities.dart';
import '../../../domain/routing/app_router.dart';
import '../../manager/home_setup_bloc/home_setup_bloc.dart';
import '../../widgets/widgets.dart';

class HomeSetupPage extends StatelessWidget {
  HomeSetupPage({super.key});

  final TextEditingController playerXController = TextEditingController();
  final TextEditingController playerOController = TextEditingController();

  bool _needsNames(HomeSetupState state) {
    return state.saveGame == SaveGame.yes;
  }

  bool _needsPlayerX(HomeSetupState state) {
    return _needsNames(state) &&
        (state.playMode == PlayMode.withPlayer ||
            state.botSymbol != PlayerSymbol.x);
  }

  bool _needsPlayerO(HomeSetupState state) {
    return _needsNames(state) &&
        (state.playMode == PlayMode.withPlayer ||
            state.botSymbol != PlayerSymbol.o);
  }

  /// Валидация перед запуском игры.
  bool _canStart(BuildContext context, HomeSetupState state) {
    if (_needsPlayerX(state) && playerXController.text.trim().isEmpty) {
      return false;
    }
    if (_needsPlayerO(state) && playerOController.text.trim().isEmpty) {
      return false;
    }
    return true;
  }

  void _onStartPressed(BuildContext context, HomeSetupState state) {
    if (!_canStart(context, state)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            state.playMode == PlayMode.withBot
                ? 'Enter player name before starting the game.'
                : 'Select both players before starting the game.',
          ),
        ),
      );
      return;
    }


    String resolveName(TextEditingController controller, String fallback) {
      final name = controller.text.trim();
      return _needsNames(state) && name.isNotEmpty ? name : fallback;
    }

    final isBotGame = state.playMode != PlayMode.withPlayer;
    final isBotX = isBotGame && state.botSymbol == PlayerSymbol.x;
    final isBotO = isBotGame && state.botSymbol == PlayerSymbol.o;

    final extra = GameConfigEntity(
      gameMode: state.gameMode,
      playMode: state.playMode,
      boardSize: state.selectedSize,
      botSymbol: state.botSymbol,
      saveGame: state.saveGame,
      playerX: isBotX
          ? 'Bot'
          : resolveName(playerXController, context.t.setup.player_x),
      playerO: isBotO
          ? 'Bot'
          : resolveName(playerOController, context.t.setup.player_o),
    );

    context.pushNamed(RouteName.playingGame, extra: extra);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeSetupBloc, HomeSetupState>(
        builder: (context, state) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 12.0,
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    HomeHeaderTitleWidget(
                      title: context.t.app.title,
                      subtitle: context.t.app.subtitle,
                    ),
                    const SizedBox(height: 20),

                    // ── Select Mode ──────────────────────────────────────────────
                    ModeSelectorWidget(
                      title: context.t.setup.mode,
                      subtitleClassic: context.t.game_modes.classic,
                      subtitleUltimate: context.t.game_modes.ultimate,
                      subtitleExpanded: context.t.game_modes.expanded,
                      subtitleThreeInARow: context.t.game_modes.three_in_a_row,
                      selectedMode: state.gameMode,
                      onModeChanged: (mode) {
                        context.read<HomeSetupBloc>().add(
                          ChangeGameModeHomeSetupEvent(gameMode: mode),
                        );
                      },
                    ),
                    GridSizeSelectorWidget(
                      title: context.t.settings.selected_size,
                      isVisible:
                          state.gameMode == GameMode.expanded ||
                          state.gameMode == GameMode.threeInARow,
                      selectedSize: state.selectedSize,
                      onSizeChanged: (size) {
                        context.read<HomeSetupBloc>().add(
                          ChangeSelectedSizeHomeSetupEvent(selectedSize: size),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // ── Play Mode ───────────────────────────────────────────────
                    PlayModeSelectorWidget(
                      playMode: state.playMode,
                      botSymbol: state.botSymbol,
                      onPlayModeChanged: (playMode) {
                        context.read<HomeSetupBloc>().add(
                          ChangePlayModeHomeSetupEvent(playMode: playMode),
                        );
                      },
                      onBotSymbolChanged: (botSymbol) {
                        context.read<HomeSetupBloc>().add(
                          ChangeBotSymbolHomeSetupEvent(botSymbol: botSymbol),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // ── Save Game ────────────────────────────────────────────────
                    SavingGameWidget(
                      title: context.t.setup.save_game,
                      subtitleYes: context.t.common.yes,
                      subtitleNo: context.t.common.no,
                      selectedSaveGame: state.saveGame,
                      onSaveGameChanged: (saveGame) {
                        context.read<HomeSetupBloc>().add(
                          ChangeSaveGameHomeSetupEvent(saveGame: saveGame),
                        );
                      },
                    ),

                    // ── Players (появляется при SaveGame.yes; в режиме с ботом — только для игрока) ──
                    AnimatedCrossFade(
                      duration: const Duration(milliseconds: 250),
                      crossFadeState: _needsNames(state)
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      firstChild: Padding(
                        padding: const EdgeInsets.only(top: 20.0),
                        child: SectionCard(
                          icon: Icons.group_rounded,
                          title: context.t.setup.players,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (_needsPlayerX(state))
                                // ── Player 1 (X) ─────────────────────────────────
                                CreatePlayerWidget(
                                  title: context.t.setup.player_1_x,
                                  hintText: context.t.setup.player_name_hint,
                                  tooltipText: context.t.setup.clear_player,
                                  playerController: playerXController,
                                  playerSymbol: PlayerSymbol.x,
                                ),
                              if (_needsPlayerX(state) && _needsPlayerO(state))
                                const SizedBox(height: 10),
                              if (_needsPlayerO(state))
                                // ── Player 2 (O) ─────────────────────────────────
                                CreatePlayerWidget(
                                  title: context.t.setup.player_2_o,
                                  hintText: context.t.setup.player_name_hint,
                                  tooltipText: context.t.setup.clear_player,
                                  playerController: playerOController,
                                  playerSymbol: PlayerSymbol.o,
                                ),
                            ],
                          ),
                        ),
                      ),
                      secondChild: const SizedBox.shrink(),
                    ),

                    const SizedBox(height: 20),

                    // ── Start Button ─────────────────────────────────────────────
                    StartButton(
                      label: context.t.start,
                      onPressed: () => _onStartPressed(context, state),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
