import 'package:drift/drift.dart';
import '../../data/data_base/app_database.dart';
import '../constants/enums.dart';
import '../entities/entities.dart';

abstract class MainRepository {
  Future<GameSessionEntity> getSession(int sessionId);

  Stream<List<GameSessionEntity>> watchSessions();

  Future<int> createSession({
    required String sessionName,
    required String playerX,
    required String playerO,
    required GameResult winnerPlayer,
    required GameMode mode,
    DateTime? playedAt,
  });

  Future<void> renameSession({required int sessionId, required String newName});

  Future<void> updateSession({required GameSessionEntity session});

  Future<void> renamePlayer({
    required int sessionId,
    required PlayerSymbol playerSymbol,
    required String newName,
  });

  Future<void> deleteSession(int sessionId);
}

class MainRepositoryImpl implements MainRepository {
  final AppDatabase _appDatabase;

  MainRepositoryImpl({required this._appDatabase});

  @override
  Future<GameSessionEntity> getSession(int sessionId) async {
    final result = await (_appDatabase.select(
      _appDatabase.gameSessionsTable,
    )..where((tbl) => tbl.id.equals(sessionId))).getSingle();
    return GameSessionEntity(
      id: result.id,
      sessionName: result.sessionName,
      playerX: result.playerX,
      playerO: result.playerO,
      gameMode: result.gameMode,
      result: result.result,
      playedAt: result.playedAt,
    );
  }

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
    required GameMode mode,
    DateTime? playedAt,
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
            gameMode: mode,
            playedAt: DateTime.now(),
          ),
        );
  }

  @override
  Future<void> renameSession({
    required int sessionId,
    required String newName,
  }) async {
    final normalizedNewName = newName.trim();
    if (normalizedNewName.isEmpty) {
      throw ArgumentError.value(newName, 'newName', 'New name must not be empty.');
    }
    await (_appDatabase.update(_appDatabase.gameSessionsTable)
          ..where((tbl) => tbl.id.equals(sessionId)))
        .write(GameSessionsTableCompanion(sessionName: Value(normalizedNewName)));
  }

  @override
  Future<void> renamePlayer({
    required int sessionId,
    required PlayerSymbol playerSymbol,
    required String newName,
  }) async {
    final normalizedNewName = newName.trim();
    if (normalizedNewName.isEmpty) {
      throw ArgumentError.value(newName, 'newName', 'New name must not be empty.');
    }
    if (playerSymbol == PlayerSymbol.x) {
      await (_appDatabase.update(_appDatabase.gameSessionsTable)
            ..where((tbl) => tbl.id.equals(sessionId)))
          .write(GameSessionsTableCompanion(playerX: Value(normalizedNewName)));
    } else if (playerSymbol == PlayerSymbol.o) {
      await (_appDatabase.update(_appDatabase.gameSessionsTable)
            ..where((tbl) => tbl.id.equals(sessionId)))
          .write(GameSessionsTableCompanion(playerO: Value(normalizedNewName)));
    }
  }

  @override
  Future<void> updateSession({required GameSessionEntity session}) async {
    final normalizedSessionName = session.sessionName.trim();
    if (normalizedSessionName.isEmpty) {
      throw ArgumentError.value(
        session.sessionName,
        'sessionName',
        'Session name must not be empty.',
      );
    }
    final normalizedPlayerX = session.playerX.trim();
    if (normalizedPlayerX.isEmpty) {
      throw ArgumentError.value(
        session.playerX,
        'playerX',
        'Player X name must not be empty.',
      );
    }
    final normalizedPlayerO = session.playerO.trim();
    if (normalizedPlayerO.isEmpty) {
      throw ArgumentError.value(
        session.playerO,
        'playerO',
        'Player O name must not be empty.',
      );
    }
    await (_appDatabase.update(
      _appDatabase.gameSessionsTable,
    )..where((tbl) => tbl.id.equals(session.id))).write(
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
