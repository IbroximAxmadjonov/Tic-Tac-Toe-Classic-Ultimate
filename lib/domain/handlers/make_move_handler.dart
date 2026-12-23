import '../constants/enums.dart';
import '../entities/entities.dart';
import '../results/make_move_results.dart';
import 'check_grid_winner_handler.dart';

MakeMoveResult makeMoveHandler({
  required GridItemsEntity gridItems,
  required GameStateEntity gameState,
  required int indexBig,
  required int indexSmall,
}) {
  final sizeBigGrid = gridItems.bigGridCrossAxisCount;
  final sizeSmallGrid = gridItems.smallGridCrossAxisCount;
  final winBigLength = gridItems.bigGridWinLength;
  final winSmallLength = gridItems.smallGridWinLength;

  /// После первого хода игрок должен следовать индексу
  /// следующей большой сетки, если она ещё не завершена.
  if (gameState.permissibleBigGrid[indexBig] == Permission.notPermissible) {
    return const MoveInvalid();
  }

  // Проверяем, свободны ли выбранная большая и маленькая клетки.
  final currentBigCell = gridItems.bigGridItems[indexBig];
  final currentSmallCell = gridItems.smallGridItems[indexBig][indexSmall];

  if (currentBigCell != CellSymbol.empty ||
      currentSmallCell != CellSymbol.empty) {
    return const MoveInvalid();
  }
  // Создаём копии игрового поля.
  final newSmallGridItems = gridItems.smallGridItems
      .map((innerList) => List<CellSymbol>.from(innerList))
      .toList();

  final newBigGridItems = List<CellSymbol>.from(gridItems.bigGridItems);

  final newPermissibleBigGrid = List<Permission>.filled(
    gridItems.bigGridItems.length,
    Permission.notPermissible,
  );

  // Размещаем символ текущего игрока.
  final symbol = gameState.currentSymbol;
  if (symbol == PlayerSymbol.x) {
    newSmallGridItems[indexBig][indexSmall] = CellSymbol.x;
  } else {
    newSmallGridItems[indexBig][indexSmall] = CellSymbol.o;
  }

  // Проверяем победу в маленькой сетке.
  final smallWinner = checkGridWinnerHandler(
    grid: newSmallGridItems[indexBig],
    size: sizeSmallGrid,
    winLength: winSmallLength,
  );

  if (smallWinner == CellSymbol.x || smallWinner == CellSymbol.o) {
    newBigGridItems[indexBig] = smallWinner;
  } else if (newSmallGridItems[indexBig].every(
    (cell) => cell != CellSymbol.empty,
  )) {
    // Маленькая сетка заполнена, но победителя нет.
    newBigGridItems[indexBig] = CellSymbol.draw;
  }

  /// Если целевая большая сетка уже завершена,
  /// следующий игрок сможет выбрать другую доступную сетку.
  final nextBigGridIndex = sizeBigGrid == 1 ? 0 : indexSmall;
  if (newBigGridItems[nextBigGridIndex] == CellSymbol.empty) {
    newPermissibleBigGrid[nextBigGridIndex] = Permission.permissible;
  } else {
    for (int i = 0; i < newPermissibleBigGrid.length; i++) {
      if (newBigGridItems[i] == CellSymbol.empty) {
        newPermissibleBigGrid[i] = Permission.permissible;
      } else {
        newPermissibleBigGrid[i] = Permission.notPermissible;
      }
    }
  }

  // Формируем обновлённые игровые данные.
  final updatedGridItems = gridItems.copyWith(
    smallGridItems: newSmallGridItems,
    bigGridItems: newBigGridItems,
  );

  final updatedGameState = gameState.copyWith(
    currentSymbol: gameState.currentSymbol == PlayerSymbol.x
        ? PlayerSymbol.o
        : PlayerSymbol.x,
    moveCount: gameState.moveCount + 1,
    permissibleBigGrid: newPermissibleBigGrid,
  );

  // Проверяем победу в большой сетке.
  final bigWinner = checkGridWinnerHandler(
    grid: newBigGridItems,
    size: sizeBigGrid,
    winLength: winBigLength,
  );

  if (bigWinner == CellSymbol.x || bigWinner == CellSymbol.o) {
    return MoveFinished(
      gridItems: updatedGridItems,
      gameState: updatedGameState.copyWith(isFinished: true),
      gameResult: bigWinner == CellSymbol.x
          ? GameResult.playerXWon
          : GameResult.playerOWon,
    );
  } else if (newBigGridItems.every((cell) => cell != CellSymbol.empty)) {
    // Ничья на всем поле
    return MoveFinished(
      gridItems: updatedGridItems,
      gameState: updatedGameState.copyWith(isFinished: true),
      gameResult: GameResult.draw,
    );
  }
  // Публикуем обновлённое состояние игры.
  return MoveSuccessful(
    gridItems: updatedGridItems,
    gameState: updatedGameState,
  );
}
