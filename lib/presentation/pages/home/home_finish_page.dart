import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/routing/app_router.dart';
import '../../../generated/slang/slang.g.dart';
import '../../manager/home_finish_cubit/home_finish_cubit.dart';
import '../../widgets/widgets.dart';

class HomeFinishPage extends StatelessWidget {
  const HomeFinishPage({super.key});

  String _gameResult(
    GameResult result,
    HomeFinishState state,
    BuildContext context,
  ) {
    return switch (result) {
      GameResult.playerXWon => context.t.game_over.winner(
        player: state.gameConfig.playerX,
      ),
      GameResult.playerOWon => context.t.game_over.winner(
        player: state.gameConfig.playerO,
      ),
      GameResult.draw => context.t.game_over.draw,
      GameResult.botWon => 'Bot won',
    };
  }

  void _onRestartPressed(BuildContext context) {
    context.pop(true);
  }

  void _onExitPressed(BuildContext context) {
    context.goNamed(RouteName.setupGame);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeFinishCubit, HomeFinishState>(
        builder: (context, state) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 12.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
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
                          onPressed: () => _onRestartPressed(context),
                          child: Text(context.t.game.restart_game),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () => _onExitPressed(context),
                          child: Text(context.t.game.reset_to_menu),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
