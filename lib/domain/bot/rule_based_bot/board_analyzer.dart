import 'package:tic_tac_toe/domain/constants/enums.dart';

class BoardAnalyzer {
  static final Map<(int, int), List<List<int>>> _linesCache = {};

  /// Returns all winning lines (horizontal, vertical, main diagonal, anti-diagonal)
  /// of length [winLength] on a [size] x [size] grid.
  static List<List<int>> getWinningLines(int size, int winLength) {
    if (winLength < 1 || winLength > size || size < 1) {
      return const [];
    }

    return _linesCache.putIfAbsent((size, winLength), () {
      final lines = <List<int>>[];

      // Horizontal lines.
      for (int row = 0; row < size; row++) {
        for (int col = 0; col <= size - winLength; col++) {
          lines.add([
            for (int i = 0; i < winLength; i++) row * size + col + i,
          ]);
        }
      }

      // Vertical lines.
      for (int col = 0; col < size; col++) {
        for (int row = 0; row <= size - winLength; row++) {
          lines.add([
            for (int i = 0; i < winLength; i++) (row + i) * size + col,
          ]);
        }
      }

      // Main diagonals (top-left to bottom-right).
      for (int row = 0; row <= size - winLength; row++) {
        for (int col = 0; col <= size - winLength; col++) {
          lines.add([
            for (int i = 0; i < winLength; i++) (row + i) * size + col + i,
          ]);
        }
      }

      // Anti-diagonals (top-right to bottom-left).
      for (int row = 0; row <= size - winLength; row++) {
        for (int col = winLength - 1; col < size; col++) {
          lines.add([
            for (int i = 0; i < winLength; i++) (row + i) * size + col - i,
          ]);
        }
      }

      return List.unmodifiable(lines.map(List<int>.unmodifiable));
    });
  }

  /// Converts a [PlayerSymbol] to the corresponding [CellSymbol].
  static CellSymbol toCellSymbol(PlayerSymbol player) {
    return player == PlayerSymbol.x ? CellSymbol.x : CellSymbol.o;
  }

  /// Returns the distinct empty cell indices where placing [player]
  /// immediately completes a winning line of [winLength] on [grid].
  static Set<int> findImmediateWinningCells({
    required List<CellSymbol> grid,
    required int size,
    required int winLength,
    required PlayerSymbol player,
  }) {
    final winningCells = <int>{};
    final lines = getWinningLines(size, winLength);
    final playerCell = toCellSymbol(player);

    for (final line in lines) {
      int playerCount = 0;
      int emptyCount = 0;
      int emptyIndex = -1;
      bool blocked = false;

      for (final index in line) {
        final cell = grid[index];
        if (cell == playerCell) {
          playerCount++;
        } else if (cell == CellSymbol.empty) {
          emptyCount++;
          emptyIndex = index;
        } else {
          blocked = true;
          break;
        }
      }

      if (!blocked && playerCount == winLength - 1 && emptyCount == 1) {
        winningCells.add(emptyIndex);
      }
    }

    return winningCells;
  }

  /// Returns all empty cell indices where placing [player] creates a Fork:
  /// at least two distinct empty cells where [player] can win immediately
  /// on their next turn.
  static List<int> findForkMoves({
    required List<CellSymbol> grid,
    required int size,
    required int winLength,
    required PlayerSymbol player,
  }) {
    final forkMoves = <int>[];
    final simulated = List<CellSymbol>.from(grid);

    for (int i = 0; i < grid.length; i++) {
      if (grid[i] != CellSymbol.empty) continue;

      simulated[i] = toCellSymbol(player);
      final immediateWins = findImmediateWinningCells(
        grid: simulated,
        size: size,
        winLength: winLength,
        player: player,
      );
      simulated[i] = CellSymbol.empty;

      if (immediateWins.length >= 2) {
        forkMoves.add(i);
      }
    }

    return forkMoves;
  }

  /// Computes a positional score for placing [player] at [cellIndex] on [grid].
  static double scoreCellPosition({
    required List<CellSymbol> grid,
    required int size,
    required int winLength,
    required int cellIndex,
    required PlayerSymbol player,
    required PlayerSymbol opponent,
  }) {
    double score = 0;
    final lines = getWinningLines(size, winLength);
    final playerCell = toCellSymbol(player);
    final opponentCell = toCellSymbol(opponent);

    for (final line in lines) {
      if (!line.contains(cellIndex)) continue;

      int playerCount = 0;
      int opponentCount = 0;
      bool hasDraw = false;

      for (final idx in line) {
        final cell = grid[idx];
        if (cell == playerCell) {
          playerCount++;
        } else if (cell == opponentCell) {
          opponentCount++;
        } else if (cell == CellSymbol.draw) {
          hasDraw = true;
          break;
        }
      }

      if (hasDraw) continue;

      if (opponentCount == 0) {
        // Line is open for the player.
        score += playerCount == 0 ? 10.0 : 25.0 * playerCount;
      } else if (playerCount == 0) {
        // Line is open for the opponent; occupying it disrupts them.
        score += 15.0 * opponentCount;
      }
    }

    // Center proximity bonus.
    final row = cellIndex ~/ size;
    final col = cellIndex % size;
    final center = (size - 1) / 2.0;
    final distFromCenter = (row - center).abs() + (col - center).abs();
    score += (size - distFromCenter) * 2.0;

    // Corner bonus.
    final isCorner = (row == 0 || row == size - 1) && (col == 0 || col == size - 1);
    if (isCorner) {
      score += 1.5;
    }

    return score;
  }
}
