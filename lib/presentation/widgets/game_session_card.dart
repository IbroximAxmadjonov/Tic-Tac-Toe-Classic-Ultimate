import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/constants/enums.dart';
import '../../domain/entities/entities.dart';

class GameSessionCard extends StatelessWidget {
  const GameSessionCard({
    super.key,
    required this.session,
    this.onTap,
    required this.resultText,
    required this.resultDrawLabel,
  });

  final String resultText;
  final String resultDrawLabel;
  final GameSessionEntity session;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final resultColor = _resultColor(colorScheme);
    final resultIcon = _resultIcon;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Session name and game mode
              Row(
                children: [
                  Expanded(
                    child: Text(
                      session.sessionName,
                      style: textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  _GameModeBadge(gameMode: session.gameMode),
                ],
              ),

              SizedBox(height: 6.h),

              // Played date
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 13.sp,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    _formatDate(session.playedAt),
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              Divider(height: 1),

              SizedBox(height: 12.h),

              // Game result
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          resultText,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          _resultLabel,
                          style: textTheme.titleMedium?.copyWith(
                            color: resultColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: resultColor.withAlpha(20),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Icon(resultIcon, color: resultColor, size: 24.sp),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _resultLabel {
    switch (session.result) {
      case GameResult.playerXWon:
        return session.playerX;
      case GameResult.playerOWon:
        return session.playerO;
      case GameResult.draw:
        return resultDrawLabel;
      case GameResult.botWon:
        return 'Bot';
    }
  }

  Color _resultColor(ColorScheme colorScheme) {
    switch (session.result) {
      case GameResult.playerXWon || GameResult.playerOWon:
        return colorScheme.primary;
      case GameResult.draw:
        return colorScheme.secondary;
      case GameResult.botWon:
        return Colors.amber.shade700;
    }
  }

  IconData get _resultIcon {
    switch (session.result) {
      case GameResult.playerXWon || GameResult.playerOWon:
        return Icons.emoji_events_outlined;
      case GameResult.draw:
        return Icons.handshake_outlined;
      case GameResult.botWon:
        return Icons.settings;
    }
  }

  String _formatDate(DateTime date) {
    final localDate = date.toLocal();

    final day = localDate.day.toString().padLeft(2, '0');
    final month = localDate.month.toString().padLeft(2, '0');
    final year = localDate.year;

    final hour = localDate.hour.toString().padLeft(2, '0');
    final minute = localDate.minute.toString().padLeft(2, '0');

    return '$day.$month.$year · $hour:$minute';
  }
}

class _GameModeBadge extends StatelessWidget {
  const _GameModeBadge({required this.gameMode});

  final GameMode gameMode;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colorScheme.primary.withAlpha(20),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        gameMode.name.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
