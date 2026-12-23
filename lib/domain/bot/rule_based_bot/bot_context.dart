import 'package:tic_tac_toe/domain/constants/enums.dart';
import 'package:tic_tac_toe/domain/entities/entities.dart';

class ValidMove {
  final int indexBig;
  final int indexSmall;

  const ValidMove({required this.indexBig, required this.indexSmall});
}

class BotContext {
  final GridItemsEntity gridItems;
  final GameMode gameMode;
  final PlayerSymbol botSymbol;
  final PlayerSymbol opponentSymbol;
  final List<ValidMove> validMoves;

  BotContext({
    required this.gridItems,
    required this.gameMode,
    required this.botSymbol,
    required this.opponentSymbol,
    required this.validMoves,
  });

  bool get isUltimate => gameMode == GameMode.ultimate;
}
