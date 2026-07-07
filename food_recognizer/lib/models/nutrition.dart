class Nutrition {
  final int calories;
  final int carbs;
  final int protein;
  final int fat;
  final int fiber;

  Nutrition({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
    required this.fiber,
  });

  factory Nutrition.fromJson(Map<String, dynamic> json) {
    return Nutrition(
      calories: _parseInt(json['calories']),
      carbs: _parseInt(json['carbs']),
      protein: _parseInt(json['protein']),
      fat: _parseInt(json['fat']),
      fiber: _parseInt(json['fiber']),
    );
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    return 0;
  }
}
