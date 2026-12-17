enum PlayerSymbol { x, o, empty, draw }

// пока не обдумал использование GameStatus и его параметров
enum GameStatus { playing, won, draw }

enum GameMode { classic, ultimate, expanded, threeInARow }

enum SaveGame { yes, no }

enum Permission { permissible, notPermissible }

enum GameResult { playerXWon, playerOWon, draw }
