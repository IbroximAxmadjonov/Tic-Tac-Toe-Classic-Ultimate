import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../manager/players_bloc/players_bloc.dart';
import '../../widgets/widgets.dart';

class StaticsPage extends StatelessWidget {
  const StaticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayersBloc, PlayersState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: state.playersList.length,
              itemBuilder: (context, index) {
                return PlayerListTileWidget(state.playersList[index]);
              },
            ),
          ),
        );
      },
    );
  }
}
