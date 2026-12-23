part of 'home_finished_bloc.dart';

class HomeFinishedState extends Equatable {
  final GameStateEntity gameState;
  final GridItemsEntity gameGridItems;
  final GameResult winnerPlayer;
  final String sessionName;
  final GameConfigEntity gameConfig;

  const HomeFinishedState({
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
