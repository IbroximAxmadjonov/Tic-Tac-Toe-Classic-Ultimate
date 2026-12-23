part of 'setting_bloc.dart';

const _keepBotSymbol = Object();

T _enumByIndex<T extends Enum>(List<T> values, int? index, T fallback) {
  if (index == null || index < 0 || index >= values.length) return fallback;
  return values[index];
}

// T? _enumByIndexOrNull<T extends Enum>(List<T> values, int? index) {
//   if (index == null || index < 0 || index >= values.length) return null;
//   return values[index];
// }

class SettingState extends Equatable {
  // 1. Настройки режима игры
  final GameMode gameMode;
  final int selectedSize;
  final SaveGame saveGame;
  final PlayMode playMode;
  final PlayerSymbol botSymbol;

  // 2. Настройки темы
  final ThemeMode themeMode;

  // 3. Настройки языка [английский, русский, узбекский]
  final AppLocale appLocale;

  // 4. Пустышки (для дальнейшей реализации):
  // Смена иконок X, O на другое
  final String customXIcon;
  final String customOIcon;

  // Громкость звука и музыки
  final double soundVolume;
  final double musicVolume;
  final bool isSoundEnabled;
  final bool isMusicEnabled;

  const SettingState({
    this.gameMode = InitialState.gameMode,
    this.selectedSize = InitialState.selectedSize,
    this.saveGame = InitialState.saveGame,
    this.playMode = InitialState.playMode,
    this.botSymbol = InitialState.botSymbol,
    this.themeMode = InitialState.themeMode,
    this.appLocale = InitialState.appLocale,
    this.customXIcon = InitialState.customXIcon,
    this.customOIcon = InitialState.customOIcon,
    this.soundVolume = InitialState.soundVolume,
    this.musicVolume = InitialState.musicVolume,
    this.isSoundEnabled = InitialState.isSoundEnabled,
    this.isMusicEnabled = InitialState.isMusicEnabled,
  });

  SettingState copyWith({
    GameMode? gameMode,
    int? selectedSize,
    SaveGame? saveGame,
    PlayMode? playMode,
    // Object? botSymbol = _keepBotSymbol,
    PlayerSymbol? botSymbol,
    ThemeMode? themeMode,
    AppLocale? appLocale,
    String? customXIcon,
    String? customOIcon,
    double? soundVolume,
    double? musicVolume,
    bool? isSoundEnabled,
    bool? isMusicEnabled,
  }) {
    return SettingState(
      gameMode: gameMode ?? this.gameMode,
      selectedSize: selectedSize ?? this.selectedSize,
      saveGame: saveGame ?? this.saveGame,
      playMode: playMode ?? this.playMode,
      // botSymbol: identical(botSymbol, _keepBotSymbol)
      //     ? this.botSymbol
      //     : botSymbol as PlayerSymbol?,
      botSymbol: botSymbol ?? this.botSymbol,
      themeMode: themeMode ?? this.themeMode,
      appLocale: appLocale ?? this.appLocale,
      customXIcon: customXIcon ?? this.customXIcon,
      customOIcon: customOIcon ?? this.customOIcon,
      soundVolume: soundVolume ?? this.soundVolume,
      musicVolume: musicVolume ?? this.musicVolume,
      isSoundEnabled: isSoundEnabled ?? this.isSoundEnabled,
      isMusicEnabled: isMusicEnabled ?? this.isMusicEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gameMode': gameMode.index,
      'selectedSize': selectedSize,
      'saveGame': saveGame.index,
      'playMode': playMode.index,
      // 'botSymbol': botSymbol?.index,
      'botSymbol': botSymbol.index,
      'themeMode': themeMode.index,
      'appLocale': appLocale.languageCode,
      'customXIcon': customXIcon,
      'customOIcon': customOIcon,
      'soundVolume': soundVolume,
      'musicVolume': musicVolume,
      'isSoundEnabled': isSoundEnabled,
      'isMusicEnabled': isMusicEnabled,
    };
  }

  factory SettingState.fromJson(Map<String, dynamic> json) {
    AppLocale locale = AppLocale.ru;
    final localeStr = json['appLocale'] as String?;
    if (localeStr == 'en') {
      locale = AppLocale.en;
    } else if (localeStr == 'uz') {
      locale = AppLocale.uz;
    }

    final playMode = _enumByIndex(
      PlayMode.values,
      json['playMode'] as int?,
      PlayMode.withPlayer,
    );
    final botSymbol = _enumByIndex(
      PlayerSymbol.values,
      json['botSymbol'] as int?,
      PlayerSymbol.x,
    );

    // final storedBotSymbol = _enumByIndexOrNull(
    //   PlayerSymbol.values,
    //   json['botSymbol'] as int?,
    // );
    // final botSymbol = playMode == PlayMode.withPlayer
    //     ? null
    //     : storedBotSymbol ?? PlayerSymbol.x;

    return SettingState(
      gameMode: GameMode.values[json['gameMode'] as int? ?? 0],
      selectedSize: json['selectedSize'] as int? ?? 4,
      saveGame: SaveGame.values[json['saveGame'] as int? ?? 1],
      playMode: playMode,
      botSymbol: botSymbol,
      themeMode: ThemeMode.values[json['themeMode'] as int? ?? 0],
      appLocale: locale,
      customXIcon: json['customXIcon'] as String? ?? 'X',
      customOIcon: json['customOIcon'] as String? ?? 'O',
      soundVolume: (json['soundVolume'] as num?)?.toDouble() ?? 1.0,
      musicVolume: (json['musicVolume'] as num?)?.toDouble() ?? 1.0,
      isSoundEnabled: json['isSoundEnabled'] as bool? ?? true,
      isMusicEnabled: json['isMusicEnabled'] as bool? ?? true,
    );
  }

  @override
  List<Object?> get props => [
    gameMode,
    selectedSize,
    saveGame,
    playMode,
    botSymbol,
    themeMode,
    appLocale,
    customXIcon,
    customOIcon,
    soundVolume,
    musicVolume,
    isSoundEnabled,
    isMusicEnabled,
  ];
}
