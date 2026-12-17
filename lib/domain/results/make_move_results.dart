import '../constants/enums.dart';
import '../entities/entities.dart';

sealed class MakeMoveResult {
  const MakeMoveResult();
}

/// Ход выполнен, игра продолжается.
class MoveSuccessful extends MakeMoveResult {
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;

  const MoveSuccessful({required this.gridItems, required this.gameState});
}

/// Ход выполнен, игра завершена.
class MoveFinished extends MakeMoveResult {
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;
  final GameResult gameResult;

  const MoveFinished({
    required this.gridItems,
    required this.gameState,
    required this.gameResult,
  });
}

/// Ход недопустим.
class MoveInvalid extends MakeMoveResult {
  const MoveInvalid();
}
