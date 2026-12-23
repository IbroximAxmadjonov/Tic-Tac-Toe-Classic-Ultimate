import 'package:flutter/material.dart';

import '../../generated/slang/slang.g.dart';
import 'enums.dart';

final class InitialState {
  // 1. Настройки режима игры
  static const GameMode gameMode = GameMode.classic;
  static const int selectedSize = 4;
  static const SaveGame saveGame = SaveGame.no;
  static const PlayMode playMode = PlayMode.withPlayer;
  static const PlayerSymbol botSymbol = PlayerSymbol.x;

  // 2. Настройки темы
  static const ThemeMode themeMode = ThemeMode.system;

  // 3. Настройки языка [английский, русский, узбекский]
  static const AppLocale appLocale = AppLocale.ru;

  // 4. Пустышки (для дальнейшей реализации):
  // Смена иконок X, O на другое
  static const String customXIcon = 'X';
  static const String customOIcon = 'O';

  // Громкость звука и музыки
  static const double soundVolume = 1.0;
  static const double musicVolume = 1.0;
  static const bool isSoundEnabled = true;
  static const bool isMusicEnabled = true;
}
