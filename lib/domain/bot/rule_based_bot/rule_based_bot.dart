import 'package:tic_tac_toe/domain/constants/enums.dart';
import 'package:tic_tac_toe/domain/entities/entities.dart';

import 'bot_context.dart';
import 'bot_move.dart';
import 'bot_rule.dart';
import 'rules.dart';

class RuleBasedBot {
  final List<BotRule> rules;

  RuleBasedBot({List<BotRule>? rules})
      : rules = List.unmodifiable(
          rules ??
              [
                ImmediateWinRule(),
                BlockWinRule(),
                CreateForkRule(),
                BlockForkRule(),
                ForcingMoveRule(),
                PositionalStrategyRule(),
                FallbackRule(),
              ],
        );

  /// Selects a deterministic valid move for [gameConfig.currentSymbol]
  /// according to the prioritized [rules].
  BotMove selectMove({
    required GridItemsEntity gridItems,
    required GameStateEntity gameState,
    required GameMode gameMode,
  }) {
    _validateInput(gridItems: gridItems, gameState: gameState);

    final botSymbol = gameState.currentSymbol;
    final opponentSymbol =
        botSymbol == PlayerSymbol.x ? PlayerSymbol.o : PlayerSymbol.x;
    final validMoves = _collectValidMoves(
      gridItems: gridItems,
      gameState: gameState,
    );

    if (validMoves.isEmpty) {
      throw StateError('No valid moves available for $botSymbol.');
    }

    final context = BotContext(
      gridItems: gridItems,
      gameMode: gameMode,
      botSymbol: botSymbol,
      opponentSymbol: opponentSymbol,
      validMoves: validMoves,
    );

    for (final rule in rules) {
      final move = rule.evaluate(context);
      if (move != null) {
        return move;
      }
    }

    throw StateError('No rule produced a valid move.');
  }

  void _validateInput({
    required GridItemsEntity gridItems,
    required GameStateEntity gameState,
  }) {
    if (gameState.isFinished) {
      throw StateError(
        'Cannot select a move when game is finished: ${gameState.isFinished}.',
      );
    }

    if (gameState.currentSymbol != PlayerSymbol.x &&
        gameState.currentSymbol != PlayerSymbol.o) {
      throw ArgumentError.value(
        gameState.currentSymbol,
        'gameState.currentSymbol',
        'Current symbol must be PlayerSymbol.x or PlayerSymbol.o.',
      );
    }

    final bigCount = gridItems.bigGridItems.length;
    if (gridItems.smallGridItems.length != bigCount) {
      throw ArgumentError(
        'Mismatch between bigGridItems length ($bigCount) '
        'and smallGridItems length (${gridItems.smallGridItems.length}).',
      );
    }

    if (gameState.permissibleBigGrid.length != bigCount) {
      throw ArgumentError(
        'Mismatch between bigGridItems length ($bigCount) '
        'and permissibleBigGrid length (${gameState.permissibleBigGrid.length}).',
      );
    }

    if (gridItems.smallGridCrossAxisCount < 1 ||
        gridItems.smallGridWinLength < 1 ||
        gridItems.smallGridWinLength > gridItems.smallGridCrossAxisCount) {
      throw ArgumentError(
        'Invalid small grid dimensions: size=${gridItems.smallGridCrossAxisCount}, '
        'winLength=${gridItems.smallGridWinLength}.',
      );
    }

    if (gridItems.bigGridCrossAxisCount < 1 ||
        gridItems.bigGridWinLength < 1 ||
        gridItems.bigGridWinLength > gridItems.bigGridCrossAxisCount) {
      throw ArgumentError(
        'Invalid big grid dimensions: size=${gridItems.bigGridCrossAxisCount}, '
        'winLength=${gridItems.bigGridWinLength}.',
      );
    }

    final expectedSmallLen =
        gridItems.smallGridCrossAxisCount * gridItems.smallGridCrossAxisCount;
    for (int i = 0; i < bigCount; i++) {
      if (gridItems.smallGridItems[i].length != expectedSmallLen) {
        throw ArgumentError(
          'smallGridItems[$i] length (${gridItems.smallGridItems[i].length}) '
          'does not match expected $expectedSmallLen.',
        );
      }
    }
  }

  List<ValidMove> _collectValidMoves({
    required GridItemsEntity gridItems,
    required GameStateEntity gameState,
  }) {
    final moves = <ValidMove>[];

    for (int indexBig = 0;
        indexBig < gridItems.bigGridItems.length;
        indexBig++) {
      if (gameState.permissibleBigGrid[indexBig] == Permission.notPermissible) {
        continue;
      }
      if (gridItems.bigGridItems[indexBig] != CellSymbol.empty) {
        continue;
      }

      final smallGrid = gridItems.smallGridItems[indexBig];
      for (int indexSmall = 0; indexSmall < smallGrid.length; indexSmall++) {
        if (smallGrid[indexSmall] == CellSymbol.empty) {
          moves.add(ValidMove(indexBig: indexBig, indexSmall: indexSmall));
        }
      }
    }

    return moves;
  }
}
