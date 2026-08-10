class User {
  final int? id;
  final String name;
  final DateTime birthDate;
  final double height;

  User({
    this.id,
    required this.name,
    required this.birthDate,
    required this.height,
  });
}