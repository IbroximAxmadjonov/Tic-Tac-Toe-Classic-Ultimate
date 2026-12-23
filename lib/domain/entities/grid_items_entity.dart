import 'package:equatable/equatable.dart';

import '../constants/enums.dart';

class GridItemsEntity extends Equatable {
  final List<CellSymbol> bigGridItems;
  final int bigGridCrossAxisCount;
  final int bigGridWinLength;

  final List<List<CellSymbol>> smallGridItems;
  final int smallGridCrossAxisCount;
  final int smallGridWinLength;

  const GridItemsEntity({
    required this.bigGridItems,
    required this.bigGridCrossAxisCount,
    required this.bigGridWinLength,
    required this.smallGridItems,
    required this.smallGridCrossAxisCount,
    required this.smallGridWinLength,
  });

  factory GridItemsEntity.classic() {
    return GridItemsEntity(
      bigGridItems: List.filled(1, CellSymbol.empty),
      bigGridCrossAxisCount: 1,
      bigGridWinLength: 1,
      smallGridItems: [List.filled(9, CellSymbol.empty)],
      smallGridCrossAxisCount: 3,
      smallGridWinLength: 3,
    );
  }

  factory GridItemsEntity.ultimate() {
    return GridItemsEntity(
      bigGridItems: List.filled(9, CellSymbol.empty),
      bigGridCrossAxisCount: 3,
      bigGridWinLength: 3,
      smallGridItems: List.generate(
        9,
        (_) => List.filled(9, CellSymbol.empty),
      ),
      smallGridCrossAxisCount: 3,
      smallGridWinLength: 3,
    );
  }

  factory GridItemsEntity.expanded(int size) {
    return GridItemsEntity(
      bigGridItems: List.filled(1, CellSymbol.empty),
      bigGridCrossAxisCount: 1,
      bigGridWinLength: 1,
      smallGridItems: [List.filled(size * size, CellSymbol.empty)],
      smallGridCrossAxisCount: size,
      smallGridWinLength: size,
    );
  }

  factory GridItemsEntity.threeInARow(int size) {
    return GridItemsEntity(
      bigGridItems: List.filled(1, CellSymbol.empty),
      bigGridCrossAxisCount: 1,
      bigGridWinLength: 1,
      smallGridItems: [List.filled(size * size, CellSymbol.empty)],
      smallGridCrossAxisCount: size,
      smallGridWinLength: 3,
    );
  }

  factory GridItemsEntity.byMode({required GameMode mode, required int size}) {
    return switch (mode) {
      GameMode.classic => GridItemsEntity.classic(),
      GameMode.ultimate => GridItemsEntity.ultimate(),
      GameMode.expanded => GridItemsEntity.expanded(size),
      GameMode.threeInARow => GridItemsEntity.threeInARow(size),
    };
  }

  GridItemsEntity copyWith({
    List<CellSymbol>? bigGridItems,
    int? bigGridCrossAxisCount,
    int? bigGridWinLength,
    List<List<CellSymbol>>? smallGridItems,
    int? smallGridCrossAxisCount,
    int? smallGridWinLength,
    int? selectedSize,
  }) {
    return GridItemsEntity(
      // Создаем копию первого уровня
      bigGridItems: bigGridItems != null
          ? List<CellSymbol>.from(bigGridItems)
          : this.bigGridItems,
      bigGridCrossAxisCount:
          bigGridCrossAxisCount ?? this.bigGridCrossAxisCount,
      bigGridWinLength: bigGridWinLength ?? this.bigGridWinLength,

      // ГЛУБОКАЯ КОПИЯ: клонируем внешний список и каждый вложенный список
      smallGridItems: smallGridItems != null
          ? smallGridItems.map((list) => List<CellSymbol>.from(list)).toList()
          : this.smallGridItems,
      smallGridCrossAxisCount:
          smallGridCrossAxisCount ?? this.smallGridCrossAxisCount,
      smallGridWinLength: smallGridWinLength ?? this.smallGridWinLength,
    );
  }

  @override
  List<Object?> get props => [
    bigGridItems,
    bigGridCrossAxisCount,
    bigGridWinLength,
    smallGridItems,
    smallGridCrossAxisCount,
    smallGridWinLength,
  ];
}
