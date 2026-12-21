import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tic_tac_toe/generated/slang/slang.g.dart';
import 'package:tic_tac_toe/presentation/manager/home_finished_bloc/home_finished_bloc.dart';

import '../../../domain/constants/enums.dart';
import '../../../domain/routing/app_router.dart';
import '../../manager/home_playing_bloc/home_playing_bloc.dart';
import '../../widgets/widgets.dart';

class HomePlayingPage extends StatelessWidget {
  const HomePlayingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: BlocConsumer<HomePlayingBloc, HomePlayingState>(
        listener: (context, state) {
          if (state.gameState.gameStatus == GameStatus.finish) {
            final extra = HomeFinishedState(
              sessionName: '${state.playerX} vs ${state.playerO}',
              playerX: state.playerX,
              playerO: state.playerO,
              winnerPlayer: state.gameResult,
              gameGridItems: state.gridItems,
              gameState: state.gameState,
              playMode: state.playMode,
              botSymbol: state.botSymbol,
            );
            context.pushNamed(RouteName.finishGame, extra: extra);
          }
        },
        builder: (context, state) {
          final gameState = state.gameState;
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 12.0,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Заголовок ──────────────────────────────────────────────────
                  // const GridHeaderTitle(),
                  // const SizedBox(height: 16),

                  // ── Статус игры ────────────────────────────────────────────────
                  SectionCard(
                    icon: Icons.person_rounded,
                    title: context.t.game.status,
                    child: Row(
                      children: [
                        // Текущий игрок
                        Expanded(
                          child: _StatChip(
                            icon: Icons.sports_esports_rounded,
                            label: context.t.game.current_turn,
                            value: gameState.currentSymbol == PlayerSymbol.x
                                ? state.playerX
                                : state.playerO,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Счётчик ходов
                        Expanded(
                          child: _StatChip(
                            icon: Icons.tag_rounded,
                            label: context.t.game.moves,
                            value: '${gameState.moveCount}',
                            color: colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Игровое поле ───────────────────────────────────────────────
                  SectionCard(
                    icon: Icons.grid_on_rounded,
                    title: context.t.game.board,
                    child: BigGridWidget(
                      gridItems: state.gridItems,
                      permissionBigGridItems: gameState.permissibleBigGrid,
                      onTapped: (indexOfBigGrid, indexOfSmallGrid) {
                        if (state.isBotTurn) return;
                        context.read<HomePlayingBloc>().add(
                          OnTappedHomePlayingEvent(
                            indexOfBigGrid: indexOfBigGrid,
                            indexOfSmallGrid: indexOfSmallGrid,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Кнопки управления ──────────────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.read<HomePlayingBloc>().add(
                          CanselHomePlayingEvent(),
                        );
                      },
                      icon: const Icon(Icons.replay_rounded, size: 22),
                      label: Text(
                        context.t.game.restart_game,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.read<HomePlayingBloc>().add(
                          CanselHomePlayingEvent(),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        size: 22,
                        color: colorScheme.onSurface,
                      ),
                      label: Text(
                        context.t.game.reset_to_menu,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: colorScheme.outlineVariant,
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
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

/// Вспомогательный виджет — карточка-чип для отображения статистики
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withAlpha(50), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: color,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
    );
  }
}
