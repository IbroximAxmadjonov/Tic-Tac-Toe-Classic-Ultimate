/// Активные стороны
enum PlayerSymbol { x, o }

/// Состояние клетки или завершённой подсетки
enum CellSymbol { x, o, empty, draw }

/// Режим игры
enum GameMode { classic, ultimate, expanded, threeInARow }

/// Игра с ботом или с играком
enum PlayMode { withPlayer, withBot }

/// Результат игры
enum GameResult { playerXWon, playerOWon, draw, botWon }

// typedef SavePlay = bool;

/// Сохранение игры
enum SaveGame { yes, no }

/// Разрешение на ход в клетке
enum Permission { permissible, notPermissible }
