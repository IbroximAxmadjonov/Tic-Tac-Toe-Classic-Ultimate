import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../domain/constants/enums.dart';
import '../../../generated/slang/slang.g.dart';
import '../../manager/sessions_bloc/sessions_bloc.dart';
import '../../widgets/widgets.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  void showSessionDialog(
    BuildContext context, {
    required int sessionId,
    required String sessionName,
    required String playerX,
    required String playerO,
    required PlayMode playMode,
  }) {
    final sessionsBloc = context.read<SessionsBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: SessionEditorWidget(
            sessionName: sessionName,
            playerX: playerX,
            playerO: playerO,
            playMode: playMode,
            onDelete: () {
              sessionsBloc.add(DeleteSessionEvent(sessionId: sessionId));
              Navigator.of(dialogContext).pop();
            },
            onSave: (sessionName, playerX, playerO) {
              sessionsBloc.add(
                UpdateSessionEvent(
                  sessionId: sessionId,
                  sessionName: sessionName,
                  playerX: playerX,
                  playerO: playerO,
                ),
              );
              Navigator.of(dialogContext).pop();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionsBloc, SessionsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(context.t.history.title)),
          body: ListView.builder(
            itemCount: state.sessionsList.length,
            padding: EdgeInsets.symmetric(horizontal: 10.0.w),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  showSessionDialog(
                    context,
                    sessionId: state.sessionsList[index].id,
                    sessionName: state.sessionsList[index].sessionName,
                    playerX: state.sessionsList[index].playerX,
                    playerO: state.sessionsList[index].playerO,
                    playMode: state.sessionsList[index].playMode,
                  );
                },
                child: GameSessionCard(
                  resultText: context.t.history.result,
                  resultDrawLabel: context.t.history.draw,
                  session: state.sessionsList[index],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
