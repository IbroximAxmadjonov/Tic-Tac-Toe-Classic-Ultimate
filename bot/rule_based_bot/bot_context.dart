import 'package:tic_tac_toe/domain/constants/enums.dart';
import 'package:tic_tac_toe/domain/entities/entities.dart';

class ValidMove {
  final int indexBig;
  final int indexSmall;

  const ValidMove({required this.indexBig, required this.indexSmall});
}

class BotContext {
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;
  final PlayerSymbol botSymbol;
  final PlayerSymbol opponentSymbol;
  final List<ValidMove> validMoves;

  BotContext({
    required this.gridItems,
    required this.gameState,
    required this.botSymbol,
    required this.opponentSymbol,
    required this.validMoves,
  });

  bool get isUltimate => gameState.gameMode == GameMode.ultimate;
}
