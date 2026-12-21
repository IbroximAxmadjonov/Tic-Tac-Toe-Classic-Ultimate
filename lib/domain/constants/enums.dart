enum PlayerSymbol { x, o, empty, draw }

// пока не обдумал использование GameStatus и его параметров
enum GameStatus { playing, setup, finish }

enum GameMode { classic, ultimate, expanded, threeInARow }

enum SaveGame { yes, no }

enum Permission { permissible, notPermissible }

enum GameResult { playerXWon, playerOWon, draw }

enum PlayMode { withPlayer, withBot }

enum BotSymbol { x, o }
