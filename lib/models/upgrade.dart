class Upgrade {
  final String id;
  final String name;
  final int baseCost;
  final int clicksPerInterval;
  final int intervalSeconds;
  int count;

  Upgrade({
    required this.id,
    required this.name,
    required this.baseCost,
    required this.clicksPerInterval,
    required this.intervalSeconds,
    this.count = 0,
  });

  int currentCost() {
    // le coût augmente avec le nombre possédé
    return (baseCost * (1 + count)).toInt();
  }

  double get clicksPerSecond {
    if (intervalSeconds == 0) return 0;
    return clicksPerInterval / intervalSeconds;
  }
}
