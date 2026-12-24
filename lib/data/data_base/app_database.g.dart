// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GameSessionsTableTable extends GameSessionsTable
    with TableInfo<$GameSessionsTableTable, GameSessionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionNameMeta = const VerificationMeta(
    'sessionName',
  );
  @override
  late final GeneratedColumn<String> sessionName = GeneratedColumn<String>(
    'session_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _playerXMeta = const VerificationMeta(
    'playerX',
  );
  @override
  late final GeneratedColumn<String> playerX = GeneratedColumn<String>(
    'player_x',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 30,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _playerOMeta = const VerificationMeta(
    'playerO',
  );
  @override
  late final GeneratedColumn<String> playerO = GeneratedColumn<String>(
    'player_o',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 30,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<GameResult, String> result =
      GeneratedColumn<String>(
        'result',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<GameResult>($GameSessionsTableTable.$converterresult);
  @override
  late final GeneratedColumnWithTypeConverter<GameMode, String> gameMode =
      GeneratedColumn<String>(
        'game_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<GameMode>($GameSessionsTableTable.$convertergameMode);
  @override
  late final GeneratedColumnWithTypeConverter<PlayMode, String> playMode =
      GeneratedColumn<String>(
        'play_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PlayMode>($GameSessionsTableTable.$converterplayMode);
  static const VerificationMeta _playedAtMeta = const VerificationMeta(
    'playedAt',
  );
  @override
  late final GeneratedColumn<DateTime> playedAt = GeneratedColumn<DateTime>(
    'played_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionName,
    playerX,
    playerO,
    result,
    gameMode,
    playMode,
    playedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_sessions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_name')) {
      context.handle(
        _sessionNameMeta,
        sessionName.isAcceptableOrUnknown(
          data['session_name']!,
          _sessionNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionNameMeta);
    }
    if (data.containsKey('player_x')) {
      context.handle(
        _playerXMeta,
        playerX.isAcceptableOrUnknown(data['player_x']!, _playerXMeta),
      );
    } else if (isInserting) {
      context.missing(_playerXMeta);
    }
    if (data.containsKey('player_o')) {
      context.handle(
        _playerOMeta,
        playerO.isAcceptableOrUnknown(data['player_o']!, _playerOMeta),
      );
    } else if (isInserting) {
      context.missing(_playerOMeta);
    }
    if (data.containsKey('played_at')) {
      context.handle(
        _playedAtMeta,
        playedAt.isAcceptableOrUnknown(data['played_at']!, _playedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_playedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameSessionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_name'],
      )!,
      playerX: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}player_x'],
      )!,
      playerO: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}player_o'],
      )!,
      result: $GameSessionsTableTable.$converterresult.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}result'],
        )!,
      ),
      gameMode: $GameSessionsTableTable.$convertergameMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}game_mode'],
        )!,
      ),
      playMode: $GameSessionsTableTable.$converterplayMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}play_mode'],
        )!,
      ),
      playedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}played_at'],
      )!,
    );
  }

  @override
  $GameSessionsTableTable createAlias(String alias) {
    return $GameSessionsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<GameResult, String, String> $converterresult =
      const EnumNameConverter<GameResult>(GameResult.values);
  static JsonTypeConverter2<GameMode, String, String> $convertergameMode =
      const EnumNameConverter<GameMode>(GameMode.values);
  static JsonTypeConverter2<PlayMode, String, String> $converterplayMode =
      const EnumNameConverter<PlayMode>(PlayMode.values);
}

class GameSessionsTableData extends DataClass
    implements Insertable<GameSessionsTableData> {
  final int id;
  final String sessionName;
  final String playerX;
  final String playerO;
  final GameResult result;
  final GameMode gameMode;
  final PlayMode playMode;
  final DateTime playedAt;
  const GameSessionsTableData({
    required this.id,
    required this.sessionName,
    required this.playerX,
    required this.playerO,
    required this.result,
    required this.gameMode,
    required this.playMode,
    required this.playedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_name'] = Variable<String>(sessionName);
    map['player_x'] = Variable<String>(playerX);
    map['player_o'] = Variable<String>(playerO);
    {
      map['result'] = Variable<String>(
        $GameSessionsTableTable.$converterresult.toSql(result),
      );
    }
    {
      map['game_mode'] = Variable<String>(
        $GameSessionsTableTable.$convertergameMode.toSql(gameMode),
      );
    }
    {
      map['play_mode'] = Variable<String>(
        $GameSessionsTableTable.$converterplayMode.toSql(playMode),
      );
    }
    map['played_at'] = Variable<DateTime>(playedAt);
    return map;
  }

  GameSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return GameSessionsTableCompanion(
      id: Value(id),
      sessionName: Value(sessionName),
      playerX: Value(playerX),
      playerO: Value(playerO),
      result: Value(result),
      gameMode: Value(gameMode),
      playMode: Value(playMode),
      playedAt: Value(playedAt),
    );
  }

  factory GameSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameSessionsTableData(
      id: serializer.fromJson<int>(json['id']),
      sessionName: serializer.fromJson<String>(json['sessionName']),
      playerX: serializer.fromJson<String>(json['playerX']),
      playerO: serializer.fromJson<String>(json['playerO']),
      result: $GameSessionsTableTable.$converterresult.fromJson(
        serializer.fromJson<String>(json['result']),
      ),
      gameMode: $GameSessionsTableTable.$convertergameMode.fromJson(
        serializer.fromJson<String>(json['gameMode']),
      ),
      playMode: $GameSessionsTableTable.$converterplayMode.fromJson(
        serializer.fromJson<String>(json['playMode']),
      ),
      playedAt: serializer.fromJson<DateTime>(json['playedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionName': serializer.toJson<String>(sessionName),
      'playerX': serializer.toJson<String>(playerX),
      'playerO': serializer.toJson<String>(playerO),
      'result': serializer.toJson<String>(
        $GameSessionsTableTable.$converterresult.toJson(result),
      ),
      'gameMode': serializer.toJson<String>(
        $GameSessionsTableTable.$convertergameMode.toJson(gameMode),
      ),
      'playMode': serializer.toJson<String>(
        $GameSessionsTableTable.$converterplayMode.toJson(playMode),
      ),
      'playedAt': serializer.toJson<DateTime>(playedAt),
    };
  }

  GameSessionsTableData copyWith({
    int? id,
    String? sessionName,
    String? playerX,
    String? playerO,
    GameResult? result,
    GameMode? gameMode,
    PlayMode? playMode,
    DateTime? playedAt,
  }) => GameSessionsTableData(
    id: id ?? this.id,
    sessionName: sessionName ?? this.sessionName,
    playerX: playerX ?? this.playerX,
    playerO: playerO ?? this.playerO,
    result: result ?? this.result,
    gameMode: gameMode ?? this.gameMode,
    playMode: playMode ?? this.playMode,
    playedAt: playedAt ?? this.playedAt,
  );
  GameSessionsTableData copyWithCompanion(GameSessionsTableCompanion data) {
    return GameSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      sessionName: data.sessionName.present
          ? data.sessionName.value
          : this.sessionName,
      playerX: data.playerX.present ? data.playerX.value : this.playerX,
      playerO: data.playerO.present ? data.playerO.value : this.playerO,
      result: data.result.present ? data.result.value : this.result,
      gameMode: data.gameMode.present ? data.gameMode.value : this.gameMode,
      playMode: data.playMode.present ? data.playMode.value : this.playMode,
      playedAt: data.playedAt.present ? data.playedAt.value : this.playedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameSessionsTableData(')
          ..write('id: $id, ')
          ..write('sessionName: $sessionName, ')
          ..write('playerX: $playerX, ')
          ..write('playerO: $playerO, ')
          ..write('result: $result, ')
          ..write('gameMode: $gameMode, ')
          ..write('playMode: $playMode, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionName,
    playerX,
    playerO,
    result,
    gameMode,
    playMode,
    playedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameSessionsTableData &&
          other.id == this.id &&
          other.sessionName == this.sessionName &&
          other.playerX == this.playerX &&
          other.playerO == this.playerO &&
          other.result == this.result &&
          other.gameMode == this.gameMode &&
          other.playMode == this.playMode &&
          other.playedAt == this.playedAt);
}

class GameSessionsTableCompanion
    extends UpdateCompanion<GameSessionsTableData> {
  final Value<int> id;
  final Value<String> sessionName;
  final Value<String> playerX;
  final Value<String> playerO;
  final Value<GameResult> result;
  final Value<GameMode> gameMode;
  final Value<PlayMode> playMode;
  final Value<DateTime> playedAt;
  const GameSessionsTableCompanion({
    this.id = const Value.absent(),
    this.sessionName = const Value.absent(),
    this.playerX = const Value.absent(),
    this.playerO = const Value.absent(),
    this.result = const Value.absent(),
    this.gameMode = const Value.absent(),
    this.playMode = const Value.absent(),
    this.playedAt = const Value.absent(),
  });
  GameSessionsTableCompanion.insert({
    this.id = const Value.absent(),
    required String sessionName,
    required String playerX,
    required String playerO,
    required GameResult result,
    required GameMode gameMode,
    required PlayMode playMode,
    required DateTime playedAt,
  }) : sessionName = Value(sessionName),
       playerX = Value(playerX),
       playerO = Value(playerO),
       result = Value(result),
       gameMode = Value(gameMode),
       playMode = Value(playMode),
       playedAt = Value(playedAt);
  static Insertable<GameSessionsTableData> custom({
    Expression<int>? id,
    Expression<String>? sessionName,
    Expression<String>? playerX,
    Expression<String>? playerO,
    Expression<String>? result,
    Expression<String>? gameMode,
    Expression<String>? playMode,
    Expression<DateTime>? playedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionName != null) 'session_name': sessionName,
      if (playerX != null) 'player_x': playerX,
      if (playerO != null) 'player_o': playerO,
      if (result != null) 'result': result,
      if (gameMode != null) 'game_mode': gameMode,
      if (playMode != null) 'play_mode': playMode,
      if (playedAt != null) 'played_at': playedAt,
    });
  }

  GameSessionsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionName,
    Value<String>? playerX,
    Value<String>? playerO,
    Value<GameResult>? result,
    Value<GameMode>? gameMode,
    Value<PlayMode>? playMode,
    Value<DateTime>? playedAt,
  }) {
    return GameSessionsTableCompanion(
      id: id ?? this.id,
      sessionName: sessionName ?? this.sessionName,
      playerX: playerX ?? this.playerX,
      playerO: playerO ?? this.playerO,
      result: result ?? this.result,
      gameMode: gameMode ?? this.gameMode,
      playMode: playMode ?? this.playMode,
      playedAt: playedAt ?? this.playedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionName.present) {
      map['session_name'] = Variable<String>(sessionName.value);
    }
    if (playerX.present) {
      map['player_x'] = Variable<String>(playerX.value);
    }
    if (playerO.present) {
      map['player_o'] = Variable<String>(playerO.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(
        $GameSessionsTableTable.$converterresult.toSql(result.value),
      );
    }
    if (gameMode.present) {
      map['game_mode'] = Variable<String>(
        $GameSessionsTableTable.$convertergameMode.toSql(gameMode.value),
      );
    }
    if (playMode.present) {
      map['play_mode'] = Variable<String>(
        $GameSessionsTableTable.$converterplayMode.toSql(playMode.value),
      );
    }
    if (playedAt.present) {
      map['played_at'] = Variable<DateTime>(playedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('sessionName: $sessionName, ')
          ..write('playerX: $playerX, ')
          ..write('playerO: $playerO, ')
          ..write('result: $result, ')
          ..write('gameMode: $gameMode, ')
          ..write('playMode: $playMode, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GameSessionsTableTable gameSessionsTable =
      $GameSessionsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [gameSessionsTable];
}

typedef $$GameSessionsTableTableCreateCompanionBuilder =
    GameSessionsTableCompanion Function({
      Value<int> id,
      required String sessionName,
      required String playerX,
      required String playerO,
      required GameResult result,
      required GameMode gameMode,
      required PlayMode playMode,
      required DateTime playedAt,
    });
typedef $$GameSessionsTableTableUpdateCompanionBuilder =
    GameSessionsTableCompanion Function({
      Value<int> id,
      Value<String> sessionName,
      Value<String> playerX,
      Value<String> playerO,
      Value<GameResult> result,
      Value<GameMode> gameMode,
      Value<PlayMode> playMode,
      Value<DateTime> playedAt,
    });

class $$GameSessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $GameSessionsTableTable> {
  $$GameSessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionName => $composableBuilder(
    column: $table.sessionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get playerX => $composableBuilder(
    column: $table.playerX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get playerO => $composableBuilder(
    column: $table.playerO,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<GameResult, GameResult, String> get result =>
      $composableBuilder(
        column: $table.result,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<GameMode, GameMode, String> get gameMode =>
      $composableBuilder(
        column: $table.gameMode,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<PlayMode, PlayMode, String> get playMode =>
      $composableBuilder(
        column: $table.playMode,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get playedAt => $composableBuilder(
    column: $table.playedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GameSessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GameSessionsTableTable> {
  $$GameSessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionName => $composableBuilder(
    column: $table.sessionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get playerX => $composableBuilder(
    column: $table.playerX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get playerO => $composableBuilder(
    column: $table.playerO,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gameMode => $composableBuilder(
    column: $table.gameMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get playMode => $composableBuilder(
    column: $table.playMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get playedAt => $composableBuilder(
    column: $table.playedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GameSessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GameSessionsTableTable> {
  $$GameSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionName => $composableBuilder(
    column: $table.sessionName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get playerX =>
      $composableBuilder(column: $table.playerX, builder: (column) => column);

  GeneratedColumn<String> get playerO =>
      $composableBuilder(column: $table.playerO, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GameResult, String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GameMode, String> get gameMode =>
      $composableBuilder(column: $table.gameMode, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PlayMode, String> get playMode =>
      $composableBuilder(column: $table.playMode, builder: (column) => column);

  GeneratedColumn<DateTime> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => column);
}

class $$GameSessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameSessionsTableTable,
          GameSessionsTableData,
          $$GameSessionsTableTableFilterComposer,
          $$GameSessionsTableTableOrderingComposer,
          $$GameSessionsTableTableAnnotationComposer,
          $$GameSessionsTableTableCreateCompanionBuilder,
          $$GameSessionsTableTableUpdateCompanionBuilder,
          (
            GameSessionsTableData,
            BaseReferences<
              _$AppDatabase,
              $GameSessionsTableTable,
              GameSessionsTableData
            >,
          ),
          GameSessionsTableData,
          PrefetchHooks Function()
        > {
  $$GameSessionsTableTableTableManager(
    _$AppDatabase db,
    $GameSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameSessionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameSessionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionName = const Value.absent(),
                Value<String> playerX = const Value.absent(),
                Value<String> playerO = const Value.absent(),
                Value<GameResult> result = const Value.absent(),
                Value<GameMode> gameMode = const Value.absent(),
                Value<PlayMode> playMode = const Value.absent(),
                Value<DateTime> playedAt = const Value.absent(),
              }) => GameSessionsTableCompanion(
                id: id,
                sessionName: sessionName,
                playerX: playerX,
                playerO: playerO,
                result: result,
                gameMode: gameMode,
                playMode: playMode,
                playedAt: playedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionName,
                required String playerX,
                required String playerO,
                required GameResult result,
                required GameMode gameMode,
                required PlayMode playMode,
                required DateTime playedAt,
              }) => GameSessionsTableCompanion.insert(
                id: id,
                sessionName: sessionName,
                playerX: playerX,
                playerO: playerO,
                result: result,
                gameMode: gameMode,
                playMode: playMode,
                playedAt: playedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GameSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameSessionsTableTable,
      GameSessionsTableData,
      $$GameSessionsTableTableFilterComposer,
      $$GameSessionsTableTableOrderingComposer,
      $$GameSessionsTableTableAnnotationComposer,
      $$GameSessionsTableTableCreateCompanionBuilder,
      $$GameSessionsTableTableUpdateCompanionBuilder,
      (
        GameSessionsTableData,
        BaseReferences<
          _$AppDatabase,
          $GameSessionsTableTable,
          GameSessionsTableData
        >,
      ),
      GameSessionsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GameSessionsTableTableTableManager get gameSessionsTable =>
      $$GameSessionsTableTableTableManager(_db, _db.gameSessionsTable);
}
