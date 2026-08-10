class Goal {
  final int? id;
  final int userId;
  final double? bodyFat;
  final double? bmi;
  final double? weight;

  Goal({
    this.id,
    required this.userId,
    this.bodyFat,
    this.bmi,
    this.weight,
  });
}