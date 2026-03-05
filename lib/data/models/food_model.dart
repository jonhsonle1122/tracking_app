import 'package:tracking_meal/domain/entities/food.dart';

class FoodModel extends Food {
  const FoodModel({
    required super.id,
    required super.name,
    required super.calories,
    required super.protein,
    required super.carbs,
    required super.fat,
  });

  factory FoodModel.fromUsdaJson(Map<String, dynamic> json) {
    final int id = json['fdcId'] as int;
    final String name = (json['description'] ?? '') as String;

    final List<dynamic> nutrients = json['foodNutrients'] ?? [];
    double calories = 0;
    double protein = 0;
    double carbs = 0;
    double fat = 0;

    for (final dynamic item in nutrients) {
      final Map<String, dynamic> n = item as Map<String, dynamic>;
      final int? nutrientId = n['nutrientId'] as int?;
      final double value = (n['value'] as num?)?.toDouble() ?? 0;

      switch (nutrientId) {
        case 1008: // Energy (kcal)
          calories = value;
          break;
        case 1003: // Protein
          protein = value;
          break;
        case 1005: // Carbohydrate
          carbs = value;
          break;
        case 1004: // Fat
          fat = value;
          break;
      }
    }

    return FoodModel(
      id: id,
      name: name,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
    );
  }
}

