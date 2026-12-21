// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../domain/constants/enums.dart';
// import '../../../generated/slang/slang.g.dart';
// import '../../manager/home_bloc/home_bloc.dart';
// import '../../widgets/widgets.dart';
//
// class GameOverHomeView extends StatelessWidget {
//   final HomeFinishedState state;
//
//   const GameOverHomeView({super.key, required this.state});
//
//   String _gameResult(GameResult result, BuildContext context) {
//     return switch (result) {
//       GameResult.playerXWon => context.t.game_over.winner(
//         player: state.playerX,
//       ),
//       GameResult.playerOWon => context.t.game_over.winner(
//         player: state.playerO,
//       ),
//       GameResult.draw => context.t.game_over.draw,
//     };
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // ── Игровое поле ───────────────────────────────────────────────
//         SectionCard(
//           icon: Icons.grid_on_rounded,
//           title: context.t.game.board,
//           child: BigGridWidget(
//             gridItems: state.gameGridItems,
//             permissionBigGridItems: state.gameState.permissibleBigGrid,
//             onTapped: (_, _) {},
//           ),
//         ),
//         Card(
//           elevation: 5,
//           color: Colors.blue,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(_gameResult(state.winnerPlayer, context)),
//               const SizedBox(height: 20),
//               Text(
//                 context.t.game_over.moves_count(
//                   count: state.gameState.moveCount.toString(),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () {
//                   context.read<HomeBloc>().add(FinishAndRestartGameHomeEvent());
//                 },
//                 child: Text(context.t.game.restart_game),
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () {
//                   context.read<HomeBloc>().add(FinishAndExitGameHomeEvent());
//                 },
//                 child: Text(context.t.game.reset_to_menu),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
