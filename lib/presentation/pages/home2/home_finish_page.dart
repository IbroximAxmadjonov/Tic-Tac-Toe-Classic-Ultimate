import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../domain/constants/enums.dart';
import '../../../domain/routing/app_router.dart';
import '../../../generated/slang/slang.g.dart';
import '../../manager/home_finished_bloc/home_finished_bloc.dart';
import '../../manager/home_playing_bloc/home_playing_bloc.dart';
import '../../manager/home_setup_bloc/home_setup_bloc.dart';
import '../../widgets/widgets.dart';

class HomeFinishPage extends StatelessWidget {
  const HomeFinishPage({super.key});

  String _gameResult(
    GameResult result,
    HomeFinishedState state,
    BuildContext context,
  ) {
    return switch (result) {
      GameResult.playerXWon => context.t.game_over.winner(
        player: state.playerX,
      ),
      GameResult.playerOWon => context.t.game_over.winner(
        player: state.playerO,
      ),
      GameResult.draw => context.t.game_over.draw,
    };
  }

  void _onRestartPressed(BuildContext context, HomeFinishedState state) {
    context.read<HomeFinishedBloc>().add(FinishGameHomeFinishedEvent());
    final extra = HomePlayingState(
      playerX: state.playerX,
      playerO: state.playerO,
      gameResult: GameResult.draw,
      gridItems: state.gameGridItems,
      gameState: state.gameState,
      playMode: state.playMode,
      botSymbol: state.botSymbol,
    );
    context.goNamed(RouteName.playingGame, extra: extra);
  }

  void _onExitPressed(BuildContext context, HomeFinishedState state) {
    context.read<HomeFinishedBloc>().add(FinishGameHomeFinishedEvent());
    final extra = HomeSetupState(
      gameMode: state.gameState.gameMode,
      selectedSize: state.gameState.permissibleBigGrid.length,
      saveGame: state.gameState.saveGame,
      playMode: state.playMode,
      botSymbol: state.botSymbol,
    );
    context.goNamed(RouteName.setupGame, extra: extra);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeFinishedBloc, HomeFinishedState>(
        builder: (context, state) {
          return Column(
            children: [
              // ── Игровое поле ───────────────────────────────────────────────
              SectionCard(
                icon: Icons.grid_on_rounded,
                title: context.t.game.board,
                child: BigGridWidget(
                  gridItems: state.gameGridItems,
                  permissionBigGridItems: state.gameState.permissibleBigGrid,
                  onTapped: (_, _) {},
                ),
              ),
              Card(
                elevation: 5,
                color: Colors.blue,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(_gameResult(state.winnerPlayer, state, context)),
                    const SizedBox(height: 20),
                    Text(
                      context.t.game_over.moves_count(
                        count: state.gameState.moveCount.toString(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => _onRestartPressed(context, state),
                      child: Text(context.t.game.restart_game),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => _onExitPressed(context, state),
                      child: Text(context.t.game.reset_to_menu),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
