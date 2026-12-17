import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tic_tac_toe/domain/entities/entities.dart';
import 'package:tic_tac_toe/generated/slang/slang.g.dart';

import '../../manager/sessions_bloc/sessions_bloc.dart';
import '../../widgets/widgets.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  void showSessionDialog(
    BuildContext context, {
    required GameSessionEntity session,
  }) {
    final sessionsBloc = context.read<SessionsBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: SessionEditorWidget(
            session: session,
            onDelete: () {
              sessionsBloc.add(DeleteSessionEvent(sessionId: session.id));
              Navigator.of(dialogContext).pop();
            },
            onSave: (updatedSession) {
              sessionsBloc.add(UpdateSessionEvent(session: updatedSession));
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
                  showSessionDialog(context, session: state.sessionsList[index]);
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
