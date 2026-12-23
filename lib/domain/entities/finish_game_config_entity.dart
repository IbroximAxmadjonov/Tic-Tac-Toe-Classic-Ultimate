import 'package:equatable/equatable.dart';

import '../constants/enums.dart';
import 'entities.dart';

class FinishGameConfigEntity extends Equatable {
  final GameConfigEntity gameConfig;
  final GridItemsEntity gridItems;
  final GameStateEntity gameState;
  final GameResult winnerPlayer;

  const FinishGameConfigEntity({
    required this.gameConfig,
    required this.gridItems,
    required this.gameState,
    required this.winnerPlayer,
  });

  @override
  List<Object?> get props => [
    gameConfig,
    gridItems,
    gameState,
    winnerPlayer,
  ];
}
