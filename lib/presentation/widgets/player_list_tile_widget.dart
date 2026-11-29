import 'package:flutter/material.dart';

import '../../domain/entities/entities.dart';

class PlayerListTileWidget extends StatelessWidget {
  const PlayerListTileWidget(this.player, {super.key});
  final PlayerEntity player;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text(player.name[0].toUpperCase()),
      ),
      title: Text(player.name),
      subtitle: Text(
        'Games: ${player.games} | '
            'Wins: ${player.wins} | '
            'Losses: ${player.losses} | '
            'Draws: ${player.draws}',
      ),
    );
  }
}
