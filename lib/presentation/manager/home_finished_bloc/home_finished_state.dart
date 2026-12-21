part of 'home_finished_bloc.dart';

class HomeFinishedState extends Equatable {
  final GameStateEntity gameState;
  final GridItemsEntity gameGridItems;
  final GameResult winnerPlayer;
  final String sessionName;
  final String playerX;
  final String playerO;
  final PlayMode playMode;
  final BotSymbol? botSymbol;

  const HomeFinishedState({
    required this.gameState,
    required this.playerX,
    required this.playerO,
    required this.sessionName,
    required this.winnerPlayer,
    required this.gameGridItems,
    required this.playMode,
    required this.botSymbol,
  });

  @override
  List<Object?> get props => [
    gameState,
    playerX,
    playerO,
    sessionName,
    winnerPlayer,
    gameGridItems,
    playMode,
    botSymbol,
  ];
}
