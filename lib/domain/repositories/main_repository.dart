import 'package:drift/drift.dart';
import '../../data/data_base/app_database.dart';
import '../constants/enums.dart';
import '../entities/entities.dart';

abstract class MainRepository {

  Stream<List<GameSessionEntity>> watchSessions();

  Future<int> createSession({
    required String sessionName,
    required String playerX,
    required String playerO,
    required GameResult winnerPlayer,
    required GameMode gameMode,
    required PlayMode playMode,
  });

  Future<void> updateSession({
    required int sessionId,
    required String sessionName,
    required String playerX,
    required String playerO,
  });

  Future<void> deleteSession(int sessionId);
}

class MainRepositoryImpl implements MainRepository {
  final AppDatabase _appDatabase;

  MainRepositoryImpl({required this._appDatabase});

  @override
  Stream<List<GameSessionEntity>> watchSessions() {
    return (_appDatabase.select(
      _appDatabase.gameSessionsTable,
    )..orderBy([(t) => OrderingTerm.desc(t.playedAt)])).watch().map(
      (event) => event
          .map(
            (data) => GameSessionEntity(
              id: data.id,
              sessionName: data.sessionName,
              playerX: data.playerX,
              playerO: data.playerO,
              gameMode: data.gameMode,
              playMode: data.playMode,
              result: data.result,
              playedAt: data.playedAt,
            ),
          )
          .toList(),
    );
  }

  @override
  Future<int> createSession({
    required String sessionName,
    required String playerX,
    required String playerO,
    required GameResult winnerPlayer,
    required GameMode gameMode,
    required PlayMode playMode,
  }) async {
    final normalizedSessionName = sessionName.trim();
    if (normalizedSessionName.isEmpty) {
      throw ArgumentError.value(
        sessionName,
        'sessionName',
        'Session name must not be empty.',
      );
    }
    final normalizedPlayerX = playerX.trim();
    if (normalizedPlayerX.isEmpty) {
      throw ArgumentError.value(
        playerX,
        'playerX',
        'Player X name must not be empty.',
      );
    }
    final normalizedPlayerO = playerO.trim();
    if (normalizedPlayerO.isEmpty) {
      throw ArgumentError.value(
        playerO,
        'playerO',
        'Player O name must not be empty.',
      );
    }

    return await _appDatabase
        .into(_appDatabase.gameSessionsTable)
        .insert(
          GameSessionsTableCompanion.insert(
            sessionName: normalizedSessionName,
            playerX: normalizedPlayerX,
            playerO: normalizedPlayerO,
            result: winnerPlayer,
            gameMode: gameMode,
            playMode: playMode,
            playedAt: DateTime.now(),
          ),
        );
  }

  @override
  Future<void> updateSession({
    required int sessionId,
    required String sessionName,
    required String playerX,
    required String playerO,
  }) async {
    final normalizedSessionName = sessionName.trim();
    if (normalizedSessionName.isEmpty) {
      throw ArgumentError.value(
        sessionName,
        'sessionName',
        'Session name must not be empty.',
      );
    }
    final normalizedPlayerX = playerX.trim();
    if (normalizedPlayerX.isEmpty) {
      throw ArgumentError.value(
        playerX,
        'playerX',
        'Player X name must not be empty.',
      );
    }
    final normalizedPlayerO = playerO.trim();
    if (normalizedPlayerO.isEmpty) {
      throw ArgumentError.value(
        playerO,
        'playerO',
        'Player O name must not be empty.',
      );
    }
    await (_appDatabase.update(
      _appDatabase.gameSessionsTable,
    )..where((tbl) => tbl.id.equals(sessionId))).write(
      GameSessionsTableCompanion(
        sessionName: Value(normalizedSessionName),
        playerX: Value(normalizedPlayerX),
        playerO: Value(normalizedPlayerO),
      ),
    );
  }

  @override
  Future<void> deleteSession(int sessionId) {
    return (_appDatabase.delete(
      _appDatabase.gameSessionsTable,
    )..where((tbl) => tbl.id.equals(sessionId))).go();
  }
}
