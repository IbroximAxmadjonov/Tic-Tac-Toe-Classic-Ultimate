import 'package:flutter/material.dart';

import '../../domain/constants/enums.dart';
import '../../utils/theme_extension.dart';

class CreatePlayerWidget extends StatelessWidget {
  const CreatePlayerWidget({
    super.key,
    required this.title,
    required this.hintText,
    required this.tooltipText,
    required this.playerController,
    required this.playerSymbol,
  });

  final String title;
  final String hintText;
  final String tooltipText;
  final TextEditingController playerController;
  final PlayerSymbol playerSymbol;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            Icons.person_rounded,
            color: playerSymbol == PlayerSymbol.x
                ? context.colorScheme.primary
                : context.colorScheme.secondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 3),
                TextField(
                  controller: playerController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintText: hintText,
                    suffixIcon: IconButton(
                      tooltip: tooltipText,
                      icon: Icon(Icons.delete, color: context.colorScheme.error,),
                      color: Colors.transparent,
                      onPressed: () => playerController.clear(),
                    ),
                    suffixIconColor: Colors.transparent,
                    filled: true,
                    fillColor: context.colorScheme.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: context.colorScheme.outlineVariant,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: context.colorScheme.primary,
                        width: 1.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
