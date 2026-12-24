import 'package:drift/drift.dart';

import '../../domain/constants/enums.dart';

class GameSessionsTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get sessionName => text().withLength(min: 1, max: 50)();

  TextColumn get playerX => text().withLength(min: 1, max: 30)();

  TextColumn get playerO => text().withLength(min: 1, max: 30)();

  TextColumn get result => textEnum<GameResult>()();

  TextColumn get gameMode => textEnum<GameMode>()();

  TextColumn get playMode => textEnum<PlayMode>()();

  DateTimeColumn get playedAt => dateTime()();
}
