import 'bot_context.dart';
import 'bot_move.dart';

abstract interface class BotRule {
  String get name;

  BotMove? evaluate(BotContext context);
}
