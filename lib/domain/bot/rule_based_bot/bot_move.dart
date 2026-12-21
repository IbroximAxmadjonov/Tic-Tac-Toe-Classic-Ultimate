class BotMove {
  final int indexBig;
  final int indexSmall;
  final String ruleName;

  const BotMove({
    required this.indexBig,
    required this.indexSmall,
    required this.ruleName,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BotMove &&
        other.indexBig == indexBig &&
        other.indexSmall == indexSmall &&
        other.ruleName == ruleName;
  }

  @override
  int get hashCode => Object.hash(indexBig, indexSmall, ruleName);

  @override
  String toString() =>
      'BotMove(indexBig: $indexBig, indexSmall: $indexSmall, ruleName: $ruleName)';
}
