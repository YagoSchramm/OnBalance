class Measurement {
  final int? id;
  final int userId;
  final DateTime measuredAt;

  final double weight;
  final double? bodyFat;
  final double? bmi;
  final double? muscleMass;
  final double? bodyWater;
  final double? boneMass;
  final double? visceralFat;
  final double? basalMetabolicRate;

  Measurement({
    this.id,
    required this.userId,
    required this.measuredAt,
    required this.weight,
    this.bodyFat,
    this.bmi,
    this.muscleMass,
    this.bodyWater,
    this.boneMass,
    this.visceralFat,
    this.basalMetabolicRate,
  });
}