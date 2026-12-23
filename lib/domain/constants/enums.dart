/// Активные стороны
enum PlayerSymbol { x, o }

/// Состояние клетки или завершённой подсетки
enum CellSymbol { x, o, empty, draw }

/// Режим игры
enum GameMode { classic, ultimate, expanded, threeInARow }

/// Игра с ботом или с играком
enum PlayMode { withPlayer, withBot }

/// Результат игры
enum GameResult { playerXWon, playerOWon, draw }

// typedef SavePlay = bool;

// пока не обдумал использование GameStatus и его параметров
enum GameStatus { playing, setup, finish }

enum SaveGame { yes, no }

enum Permission { permissible, notPermissible }
