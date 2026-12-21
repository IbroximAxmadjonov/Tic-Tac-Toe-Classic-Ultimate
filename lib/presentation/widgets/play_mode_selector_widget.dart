import 'package:flutter/material.dart';

import '../../domain/constants/enums.dart';
import 'widgets.dart';

class PlayModeSelectorWidget extends StatelessWidget {
  final PlayMode playMode;
  final BotSymbol? botSymbol;
  final ValueChanged<PlayMode> onPlayModeChanged;
  final ValueChanged<BotSymbol> onBotSymbolChanged;

  const PlayModeSelectorWidget({
    super.key,
    required this.playMode,
    required this.botSymbol,
    required this.onPlayModeChanged,
    required this.onBotSymbolChanged,
  });

  @override
  Widget build(BuildContext context) {
    final showBotSymbol = playMode == PlayMode.withBot;

    return SectionCard(
      icon: Icons.sports_esports_rounded,
      title: 'PvP / PvB',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TileWidget(
                  value: PlayMode.withPlayer,
                  title: 'PvP',
                  isSelected: playMode == PlayMode.withPlayer,
                  onSelected: (value) => onPlayModeChanged(value as PlayMode),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TileWidget(
                  value: PlayMode.withBot,
                  title: 'PvB',
                  isSelected: playMode == PlayMode.withBot,
                  onSelected: (value) => onPlayModeChanged(value as PlayMode),
                ),
              ),
            ],
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 250),
            crossFadeState: showBotSymbol
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  Expanded(
                    child: TileWidget(
                      value: BotSymbol.x,
                      title: 'BotX',
                      isSelected: botSymbol == BotSymbol.x,
                      onSelected: (value) =>
                          onBotSymbolChanged(value as BotSymbol),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TileWidget(
                      value: BotSymbol.o,
                      title: 'BotO',
                      isSelected: botSymbol == BotSymbol.o,
                      onSelected: (value) =>
                          onBotSymbolChanged(value as BotSymbol),
                    ),
                  ),
                ],
              ),
            ),
            secondChild: const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
