// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:tic_tac_toe/generated/slang/slang.g.dart';
//
// import '../../../domain/constants/enums.dart';
// import '../../manager/home_bloc/home_bloc.dart';
// import '../../widgets/widgets.dart';
//
// class SetupHomeView extends StatelessWidget {
//   SetupHomeView({super.key, required this.state});
//
//   final HomeSetupState state;
//   final TextEditingController playerXController = TextEditingController();
//   final TextEditingController playerOController = TextEditingController();
//
//   /// Валидация перед запуском игры.
//   bool _canStart(BuildContext context) {
//     if (state.saveGame == SaveGame.no) return true;
//     return playerXController.text.isNotEmpty &&
//         playerOController.text.isNotEmpty;
//   }
//
//   void _onStartPressed(BuildContext context) {
//     if (!_canStart(context)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Select both players before starting the game.'),
//         ),
//       );
//       return;
//     }
//
//     context.read<HomeBloc>().add(
//       StartGameHomeEvent(
//         gameMode: state.gameMode,
//         selectedSize: state.selectedSize,
//         saveGame: state.saveGame,
//         playerX: playerXController.text.isEmpty
//             ? context.t.setup.player_x
//             : playerXController.text,
//         playerO: playerOController.text.isEmpty
//             ? context.t.setup.player_o
//             : playerOController.text,
//         playMode: state.playMode,
//         botSymbol: state.botSymbol,
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
//         child: SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               HomeHeaderTitleWidget(
//                 title: context.t.app.title,
//                 subtitle: context.t.app.subtitle,
//               ),
//               const SizedBox(height: 20),
//
//               // ── Select Mode ──────────────────────────────────────────────
//               ModeSelectorWidget(
//                 title: context.t.setup.mode,
//                 subtitleClassic: context.t.game_modes.classic,
//                 subtitleUltimate: context.t.game_modes.ultimate,
//                 subtitleExpanded: context.t.game_modes.expanded,
//                 subtitleThreeInARow: context.t.game_modes.three_in_a_row,
//                 selectedMode: state.gameMode,
//                 onModeChanged: (mode) {
//                   context.read<HomeBloc>().add(
//                     ChangeGameModeHomeEvent(gameMode: mode),
//                   );
//                 },
//               ),
//               GridSizeSelectorWidget(
//                 title: context.t.settings.selected_size,
//                 isVisible:
//                     state.gameMode == GameMode.expanded ||
//                     state.gameMode == GameMode.threeInARow,
//                 selectedSize: state.selectedSize,
//                 onSizeChanged: (size) {
//                   context.read<HomeBloc>().add(
//                     ChangeSelectedSizeHomeEvent(selectedSize: size),
//                   );
//                 },
//               ),
//               const SizedBox(height: 20),
//
//               // ── Play Mode ───────────────────────────────────────────────
//               PlayModeSelectorWidget(
//                 playMode: state.playMode,
//                 botSymbol: state.botSymbol,
//                 onPlayModeChanged: (playMode) {
//                   context.read<HomeBloc>().add(
//                     ChangePlayModeHomeEvent(playMode: playMode),
//                   );
//                 },
//                 onBotSymbolChanged: (botSymbol) {
//                   context.read<HomeBloc>().add(
//                     ChangeBotSymbolHomeEvent(botSymbol: botSymbol),
//                   );
//                 },
//               ),
//               const SizedBox(height: 20),
//
//               // ── Save Game ────────────────────────────────────────────────
//               SavingGameWidget(
//                 title: context.t.setup.save_game,
//                 subtitleYes: context.t.common.yes,
//                 subtitleNo: context.t.common.no,
//                 selectedSaveGame: state.saveGame,
//                 onSaveGameChanged: (saveGame) {
//                   context.read<HomeBloc>().add(
//                     ChangeSaveGameHomeEvent(saveGame: saveGame),
//                   );
//                 },
//               ),
//
//               // ── Players (появляется только при SaveGame.yes) ─────────────
//               AnimatedCrossFade(
//                 duration: const Duration(milliseconds: 250),
//                 crossFadeState: state.saveGame == SaveGame.yes
//                     ? CrossFadeState.showFirst
//                     : CrossFadeState.showSecond,
//                 firstChild: Padding(
//                   padding: const EdgeInsets.only(top: 20.0),
//                   child: SectionCard(
//                     icon: Icons.group_rounded,
//                     title: context.t.setup.players,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         // ── Player 1 (X) ─────────────────────────────────
//                         CreatePlayerWidget(
//                           title: context.t.setup.player_1_x,
//                           hintText: context.t.setup.player_name_hint,
//                           tooltipText: context.t.setup.clear_player,
//                           playerController: playerXController,
//                           playerSymbol: PlayerSymbol.x,
//                         ),
//                         const SizedBox(height: 10),
//                         // ── Player 2 (O) ─────────────────────────────────
//                         CreatePlayerWidget(
//                           title: context.t.setup.player_2_o,
//                           hintText: context.t.setup.player_name_hint,
//                           tooltipText: context.t.setup.clear_player,
//                           playerController: playerOController,
//                           playerSymbol: PlayerSymbol.o,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 secondChild: const SizedBox.shrink(),
//               ),
//
//               const SizedBox(height: 20),
//
//               // ── Start Button ─────────────────────────────────────────────
//               StartButton(
//                 label: context.t.start,
//                 onPressed: () => _onStartPressed(context),
//               ),
//
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
