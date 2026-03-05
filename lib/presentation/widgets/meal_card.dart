import 'package:flutter/material.dart';
import 'package:tracking_meal/domain/entities/meal.dart';
import 'package:tracking_meal/presentation/widgets/food_item_tile.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onAddFood;

  const MealCard({
    super.key,
    required this.meal,
    required this.onAddFood,
  });

  @override
  Widget build(BuildContext context) {
    final double consumed = meal.consumedCalories;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  meal.mealName,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '${consumed.toStringAsFixed(0)} / ${meal.targetCalories.toStringAsFixed(0)} kcal',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (meal.foods.isEmpty)
              Text(
                'Chưa có món ăn',
                style: Theme.of(context).textTheme.bodySmall,
              )
            else
              Column(
                children: meal.foods
                    .map((foodLog) => FoodItemTile(foodLog: foodLog))
                    .toList(),
              ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onAddFood,
                icon: const Icon(Icons.add),
                label: const Text('Add Food'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

