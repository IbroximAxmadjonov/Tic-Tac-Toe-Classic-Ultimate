import 'package:tic_tac_toe/domain/constants/enums.dart';
import 'package:tic_tac_toe/domain/handlers/check_grid_winner_handler.dart';

import 'board_analyzer.dart';
import 'bot_context.dart';
import 'bot_move.dart';
import 'bot_rule.dart';

/// 1. Immediate Win: Win immediately if a winning move is available.
class ImmediateWinRule implements BotRule {
  @override
  String get name => 'Immediate Win';

  @override
  BotMove? evaluate(BotContext context) {
    final grid = context.gridItems;
    final bot = context.botSymbol;

    if (!context.isUltimate) {
      final wins = BoardAnalyzer.findImmediateWinningCells(
        grid: grid.smallGridItems[0],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: bot,
      );
      if (wins.isEmpty) return null;
      final sorted = wins.toList()..sort();
      return BotMove(indexBig: 0, indexSmall: sorted.first, ruleName: name);
    }

    // In Ultimate mode, first check for a move that wins the entire big grid.
    final bigWinMoves = <ValidMove>[];
    final smallWinMoves = <ValidMove>[];
    final botCell = BoardAnalyzer.toCellSymbol(bot);

    for (final move in context.validMoves) {
      final smallGrid = List<CellSymbol>.from(grid.smallGridItems[move.indexBig]);
      smallGrid[move.indexSmall] = botCell;

      final smallWinner = checkGridWinnerHandler(
        grid: smallGrid,
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
      );

      if (smallWinner != botCell) continue;

      final bigGrid = List<CellSymbol>.from(grid.bigGridItems);
      bigGrid[move.indexBig] = botCell;
      final bigWinner = checkGridWinnerHandler(
        grid: bigGrid,
        size: grid.bigGridCrossAxisCount,
        winLength: grid.bigGridWinLength,
      );

      if (bigWinner == botCell) {
        bigWinMoves.add(move);
      } else {
        smallWinMoves.add(move);
      }
    }

    if (bigWinMoves.isNotEmpty) {
      final chosen = bigWinMoves.first;
      return BotMove(
        indexBig: chosen.indexBig,
        indexSmall: chosen.indexSmall,
        ruleName: name,
      );
    }

    if (smallWinMoves.isNotEmpty) {
      final chosen = _pickBestUltimateMove(context, smallWinMoves);
      return BotMove(
        indexBig: chosen.indexBig,
        indexSmall: chosen.indexSmall,
        ruleName: name,
      );
    }

    return null;
  }
}

/// 2. Block Win: Prevent the opponent from winning on their next move.
class BlockWinRule implements BotRule {
  @override
  String get name => 'Block Win';

  @override
  BotMove? evaluate(BotContext context) {
    final grid = context.gridItems;
    final opponent = context.opponentSymbol;

    if (!context.isUltimate) {
      final oppWins = BoardAnalyzer.findImmediateWinningCells(
        grid: grid.smallGridItems[0],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      );
      if (oppWins.isEmpty) return null;
      final sorted = oppWins.toList()..sort();
      return BotMove(indexBig: 0, indexSmall: sorted.first, ruleName: name);
    }

    final bigBlockMoves = <ValidMove>[];
    final smallBlockMoves = <ValidMove>[];
    final opponentCell = BoardAnalyzer.toCellSymbol(opponent);

    final permissibleBigIndices = {
      for (final m in context.validMoves) m.indexBig,
    };

    for (final indexBig in permissibleBigIndices) {
      final oppWins = BoardAnalyzer.findImmediateWinningCells(
        grid: grid.smallGridItems[indexBig],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      );
      if (oppWins.isEmpty) continue;

      final simulatedBig = List<CellSymbol>.from(grid.bigGridItems);
      simulatedBig[indexBig] = opponentCell;
      final wouldWinBig = checkGridWinnerHandler(
            grid: simulatedBig,
            size: grid.bigGridCrossAxisCount,
            winLength: grid.bigGridWinLength,
          ) ==
          opponentCell;

      final sortedWins = oppWins.toList()..sort();
      for (final indexSmall in sortedWins) {
        final move = ValidMove(indexBig: indexBig, indexSmall: indexSmall);
        if (wouldWinBig) {
          bigBlockMoves.add(move);
        } else {
          smallBlockMoves.add(move);
        }
      }
    }

    if (bigBlockMoves.isNotEmpty) {
      final chosen = _pickBestUltimateMove(context, bigBlockMoves);
      return BotMove(
        indexBig: chosen.indexBig,
        indexSmall: chosen.indexSmall,
        ruleName: name,
      );
    }

    if (smallBlockMoves.isNotEmpty) {
      final chosen = _pickBestUltimateMove(context, smallBlockMoves);
      return BotMove(
        indexBig: chosen.indexBig,
        indexSmall: chosen.indexSmall,
        ruleName: name,
      );
    }

    return null;
  }
}

/// 3. Create Fork: Find a move that creates at least two independent
///    immediate winning opportunities (distinct winning cells).
class CreateForkRule implements BotRule {
  @override
  String get name => 'Create Fork';

  @override
  BotMove? evaluate(BotContext context) {
    final grid = context.gridItems;
    final bot = context.botSymbol;

    if (!context.isUltimate) {
      final forks = BoardAnalyzer.findForkMoves(
        grid: grid.smallGridItems[0],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: bot,
      );
      if (forks.isEmpty) return null;
      return BotMove(indexBig: 0, indexSmall: forks.first, ruleName: name);
    }

    final forkMoves = <ValidMove>[];
    final permissibleBigIndices = {
      for (final m in context.validMoves) m.indexBig,
    };

    for (final indexBig in permissibleBigIndices) {
      final forks = BoardAnalyzer.findForkMoves(
        grid: grid.smallGridItems[indexBig],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: bot,
      );
      for (final indexSmall in forks) {
        forkMoves.add(ValidMove(indexBig: indexBig, indexSmall: indexSmall));
      }
    }

    if (forkMoves.isEmpty) return null;
    final chosen = _pickBestUltimateMove(context, forkMoves);
    return BotMove(
      indexBig: chosen.indexBig,
      indexSmall: chosen.indexSmall,
      ruleName: name,
    );
  }
}

/// 4. Block Fork: Prevent the opponent from creating a Fork.
class BlockForkRule implements BotRule {
  @override
  String get name => 'Block Fork';

  @override
  BotMove? evaluate(BotContext context) {
    final grid = context.gridItems;
    final opponent = context.opponentSymbol;

    if (!context.isUltimate) {
      final oppForks = BoardAnalyzer.findForkMoves(
        grid: grid.smallGridItems[0],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      );
      // When opponent has a single fork move, occupying it directly blocks the fork.
      // When opponent has 2+ fork moves, ForcingMoveRule handles it by forcing defense.
      if (oppForks.length == 1) {
        return BotMove(indexBig: 0, indexSmall: oppForks.first, ruleName: name);
      }
      return null;
    }

    final blockMoves = <ValidMove>[];
    final permissibleBigIndices = {
      for (final m in context.validMoves) m.indexBig,
    };

    for (final indexBig in permissibleBigIndices) {
      final oppForks = BoardAnalyzer.findForkMoves(
        grid: grid.smallGridItems[indexBig],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      );
      if (oppForks.length == 1) {
        blockMoves.add(ValidMove(indexBig: indexBig, indexSmall: oppForks.first));
      }
    }

    if (blockMoves.isEmpty) return null;
    final chosen = _pickBestUltimateMove(context, blockMoves);
    return BotMove(
      indexBig: chosen.indexBig,
      indexSmall: chosen.indexSmall,
      ruleName: name,
    );
  }
}

/// 5. Forcing Move: Create an immediate winning threat when this helps
///    prevent an opponent Fork.
class ForcingMoveRule implements BotRule {
  @override
  String get name => 'Forcing Move';

  @override
  BotMove? evaluate(BotContext context) {
    final grid = context.gridItems;
    final bot = context.botSymbol;
    final opponent = context.opponentSymbol;

    if (!context.isUltimate) {
      final oppForks = BoardAnalyzer.findForkMoves(
        grid: grid.smallGridItems[0],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      ).toSet();

      if (oppForks.isEmpty) return null;

      final forcingMoves = _findForcingCellsInGrid(
        grid: grid.smallGridItems[0],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        bot: bot,
        oppForks: oppForks,
      );
      if (forcingMoves.isEmpty) return null;
      return BotMove(indexBig: 0, indexSmall: forcingMoves.first, ruleName: name);
    }

    final forcingMoves = <ValidMove>[];
    final permissibleBigIndices = {
      for (final m in context.validMoves) m.indexBig,
    };

    for (final indexBig in permissibleBigIndices) {
      final oppForks = BoardAnalyzer.findForkMoves(
        grid: grid.smallGridItems[indexBig],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      ).toSet();

      if (oppForks.isEmpty) continue;

      final cells = _findForcingCellsInGrid(
        grid: grid.smallGridItems[indexBig],
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        bot: bot,
        oppForks: oppForks,
      );
      for (final indexSmall in cells) {
        forcingMoves.add(ValidMove(indexBig: indexBig, indexSmall: indexSmall));
      }
    }

    if (forcingMoves.isEmpty) return null;
    final chosen = _pickBestUltimateMove(context, forcingMoves);
    return BotMove(
      indexBig: chosen.indexBig,
      indexSmall: chosen.indexSmall,
      ruleName: name,
    );
  }

  List<int> _findForcingCellsInGrid({
    required List<CellSymbol> grid,
    required int size,
    required int winLength,
    required PlayerSymbol bot,
    required Set<int> oppForks,
  }) {
    final result = <int>[];
    final simulated = List<CellSymbol>.from(grid);
    final botCell = BoardAnalyzer.toCellSymbol(bot);

    for (int i = 0; i < grid.length; i++) {
      if (grid[i] != CellSymbol.empty) continue;

      simulated[i] = botCell;
      final threats = BoardAnalyzer.findImmediateWinningCells(
        grid: simulated,
        size: size,
        winLength: winLength,
        player: bot,
      );
      simulated[i] = CellSymbol.empty;

      // A single-cell threat forces the opponent to occupy that cell.
      // It succeeds in preventing the fork if the forced cell is not a fork cell.
      if (threats.length == 1 && !oppForks.contains(threats.first)) {
        result.add(i);
      }
    }

    return result;
  }
}

/// 6. Positional Strategy: Evaluate strategically valuable positions
///    when no higher-priority rule applies.
class PositionalStrategyRule implements BotRule {
  @override
  String get name => 'Positional Strategy';

  @override
  BotMove? evaluate(BotContext context) {
    if (context.validMoves.isEmpty) return null;

    if (!context.isUltimate) {
      final grid = context.gridItems;
      ValidMove? bestMove;
      double bestScore = double.negativeInfinity;

      for (final move in context.validMoves) {
        final score = BoardAnalyzer.scoreCellPosition(
          grid: grid.smallGridItems[0],
          size: grid.smallGridCrossAxisCount,
          winLength: grid.smallGridWinLength,
          cellIndex: move.indexSmall,
          player: context.botSymbol,
          opponent: context.opponentSymbol,
        );
        if (score > bestScore) {
          bestScore = score;
          bestMove = move;
        }
      }

      if (bestMove == null) return null;
      return BotMove(
        indexBig: bestMove.indexBig,
        indexSmall: bestMove.indexSmall,
        ruleName: name,
      );
    }

    final chosen = _pickBestUltimateMove(context, context.validMoves);
    return BotMove(
      indexBig: chosen.indexBig,
      indexSmall: chosen.indexSmall,
      ruleName: name,
    );
  }
}

/// 7. Fallback: Select a valid empty cell deterministically.
class FallbackRule implements BotRule {
  @override
  String get name => 'Fallback';

  @override
  BotMove? evaluate(BotContext context) {
    if (context.validMoves.isEmpty) return null;
    final first = context.validMoves.first;
    return BotMove(
      indexBig: first.indexBig,
      indexSmall: first.indexSmall,
      ruleName: name,
    );
  }
}

/// Scores candidate moves in Ultimate Tic Tac Toe considering both local
/// board value, big-grid strategic value, and the target board sent to opponent.
ValidMove _pickBestUltimateMove(BotContext context, List<ValidMove> candidates) {
  final grid = context.gridItems;
  final bot = context.botSymbol;
  final opponent = context.opponentSymbol;
  final botCell = BoardAnalyzer.toCellSymbol(bot);
  final opponentCell = BoardAnalyzer.toCellSymbol(opponent);

  ValidMove bestMove = candidates.first;
  double bestScore = double.negativeInfinity;

  for (final move in candidates) {
    double score = 0;

    // 1. Local cell value within its small grid.
    score += BoardAnalyzer.scoreCellPosition(
      grid: grid.smallGridItems[move.indexBig],
      size: grid.smallGridCrossAxisCount,
      winLength: grid.smallGridWinLength,
      cellIndex: move.indexSmall,
      player: bot,
      opponent: opponent,
    );

    // 2. Strategic value of the big grid cell we are playing in.
    score += BoardAnalyzer.scoreCellPosition(
          grid: grid.bigGridItems,
          size: grid.bigGridCrossAxisCount,
          winLength: grid.bigGridWinLength,
          cellIndex: move.indexBig,
          player: bot,
          opponent: opponent,
        ) *
        0.5;

    // 3. Routing evaluation: which big grid will the opponent be sent to?
    final nextBigIndex = move.indexSmall;
    final targetBigStatus = _projectedBigCellStatus(
      context: context,
      playedBig: move.indexBig,
      playedSmall: move.indexSmall,
      targetBig: nextBigIndex,
    );

    if (targetBigStatus != CellSymbol.empty) {
      // Sending opponent to a completed board grants them a free choice.
      score -= 80.0;
    } else {
      final targetSmallGrid = List<CellSymbol>.from(grid.smallGridItems[nextBigIndex]);
      if (nextBigIndex == move.indexBig) {
        targetSmallGrid[move.indexSmall] = botCell;
      }

      final oppWinsInTarget = BoardAnalyzer.findImmediateWinningCells(
        grid: targetSmallGrid,
        size: grid.smallGridCrossAxisCount,
        winLength: grid.smallGridWinLength,
        player: opponent,
      );

      if (oppWinsInTarget.isNotEmpty) {
        // Check if winning targetBig would win the whole game for opponent.
        final simulatedBig = List<CellSymbol>.from(grid.bigGridItems);
        simulatedBig[nextBigIndex] = opponentCell;
        final oppWinsGame = checkGridWinnerHandler(
              grid: simulatedBig,
              size: grid.bigGridCrossAxisCount,
              winLength: grid.bigGridWinLength,
            ) ==
            opponentCell;

        score -= oppWinsGame ? 500.0 : 100.0;
      } else {
        final oppForksInTarget = BoardAnalyzer.findForkMoves(
          grid: targetSmallGrid,
          size: grid.smallGridCrossAxisCount,
          winLength: grid.smallGridWinLength,
          player: opponent,
        );
        if (oppForksInTarget.isNotEmpty) {
          score -= 40.0;
        }
      }
    }

    if (score > bestScore) {
      bestScore = score;
      bestMove = move;
    }
  }

  return bestMove;
}

CellSymbol _projectedBigCellStatus({
  required BotContext context,
  required int playedBig,
  required int playedSmall,
  required int targetBig,
}) {
  final grid = context.gridItems;
  if (targetBig != playedBig) {
    return grid.bigGridItems[targetBig];
  }

  final simulatedSmall = List<CellSymbol>.from(grid.smallGridItems[playedBig]);
  simulatedSmall[playedSmall] = BoardAnalyzer.toCellSymbol(context.botSymbol);

  final winner = checkGridWinnerHandler(
    grid: simulatedSmall,
    size: grid.smallGridCrossAxisCount,
    winLength: grid.smallGridWinLength,
  );
  if (winner == CellSymbol.x || winner == CellSymbol.o) {
    return winner;
  }
  if (simulatedSmall.every((cell) => cell != CellSymbol.empty)) {
    return CellSymbol.draw;
  }
  return CellSymbol.empty;
}
