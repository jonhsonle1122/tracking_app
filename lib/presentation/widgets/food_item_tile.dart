import 'package:flutter/material.dart';
import 'package:tracking_meal/domain/entities/food_log.dart';

class FoodItemTile extends StatelessWidget {
  final FoodLog foodLog;

  const FoodItemTile({super.key, required this.foodLog});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      title: Text(foodLog.food.name),
      subtitle: Text(
        '${foodLog.grams.toStringAsFixed(0)} g • '
        '${foodLog.calories.toStringAsFixed(0)} kcal',
      ),
    );
  }
}

