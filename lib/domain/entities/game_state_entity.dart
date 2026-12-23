import 'package:equatable/equatable.dart';

import '../constants/enums.dart';

class GameStateEntity extends Equatable {
  final PlayerSymbol currentSymbol;
  final int moveCount;
  final List<Permission> permissibleBigGrid;
  final bool isFinished;

  const GameStateEntity({
    this.currentSymbol = PlayerSymbol.x,
    this.moveCount = 0,
    required this.permissibleBigGrid,
    this.isFinished = false,
  });

  factory GameStateEntity.initial(int bigGridLength) {
    return GameStateEntity(
      permissibleBigGrid: List.filled(bigGridLength, Permission.permissible),
    );
  }

  GameStateEntity copyWith({
    PlayerSymbol? currentSymbol,
    int? moveCount,
    List<Permission>? permissibleBigGrid,
    bool? isFinished,
  }) {
    return GameStateEntity(
      currentSymbol: currentSymbol ?? this.currentSymbol,
      moveCount: moveCount ?? this.moveCount,
      permissibleBigGrid: permissibleBigGrid ?? this.permissibleBigGrid,
      isFinished: isFinished ?? this.isFinished,
    );
  }

  @override
  List<Object?> get props => [
    currentSymbol,
    moveCount,
    permissibleBigGrid,
    isFinished,
  ];
}
