class CostResult {
  final double generator;
  final double edl;
  final double solar;
  final String cheapest;
  final double savings;

  const CostResult({
    required this.generator,
    required this.edl,
    required this.solar,
    required this.cheapest,
    required this.savings,
  });
}

class CostCalculator {
  // Demo rates: replace with actual project rates.
  static const double edlRatePerKwh = 0.10;
  static const double solarRatePerKwh = 0.04;

  static CostResult calculate({
    required double amps,
    required double price,
    required double edlHours,
    required double load,
  }) {
    // Demonstration formulas only.
    final generator = amps * price;

    final dailyEnergy = (load / 1000) * 30;

    final edl = dailyEnergy * edlHours * edlRatePerKwh;

    final solar = dailyEnergy * (24 - edlHours) * solarRatePerKwh;

    final results = {'Generator': generator, 'EDL': edl, 'Solar / UPS': solar};

    final cheapestEntry = results.entries.reduce(
      (a, b) => a.value <= b.value ? a : b,
    );

    final highestCost = results.values.reduce((a, b) => a >= b ? a : b);
    return CostResult(
      generator: generator,
      edl: edl,
      solar: solar,
      cheapest: cheapestEntry.key,
      savings: highestCost - cheapestEntry.value,
    );
  }
}
