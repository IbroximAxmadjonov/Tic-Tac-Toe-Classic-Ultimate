part of 'home_finish_cubit.dart';

class HomeFinishState extends Equatable {
  final GameStateEntity gameState;
  final GridItemsEntity gameGridItems;
  final GameResult winnerPlayer;
  final String sessionName;
  final GameConfigEntity gameConfig;

  const HomeFinishState({
    required this.sessionName,
    required this.winnerPlayer,
    required this.gameState,
    required this.gameGridItems,
    required this.gameConfig,
  });

  @override
  List<Object?> get props => [
    gameState,
    sessionName,
    winnerPlayer,
    gameGridItems,
    gameConfig,
  ];
}
