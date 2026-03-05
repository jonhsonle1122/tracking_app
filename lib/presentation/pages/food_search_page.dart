import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tracking_meal/domain/entities/food_log.dart';
import 'package:tracking_meal/presentation/controllers/food_search_controller.dart';
import 'package:tracking_meal/presentation/controllers/meal_controller.dart';
import 'package:tracking_meal/presentation/widgets/food_search_bar.dart';

class FoodSearchPage extends StatelessWidget {
  const FoodSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FoodSearchController foodSearchController =
        Get.find<FoodSearchController>();
    final MealController mealController = Get.find<MealController>();
    final String mealName = Get.arguments as String;

    return Scaffold(
      appBar: AppBar(
        title: Text('Add Food to $mealName'),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16),
            child: FoodSearchBar(
              onChanged: foodSearchController.onQueryChanged,
            ),
          ),
          Expanded(
            child: Obx(
              () {
                if (foodSearchController.isLoading.value &&
                    foodSearchController.foods.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (foodSearchController.error.value != null) {
                  return Center(
                    child: Text(foodSearchController.error.value!),
                  );
                }
                final foods = foodSearchController.foods;
                if (foods.isEmpty) {
                  return const Center(child: Text('Không có kết quả'));
                }
                return NotificationListener<ScrollNotification>(
                  onNotification: (ScrollNotification notification) {
                    if (notification.metrics.pixels >=
                            notification.metrics.maxScrollExtent - 200 &&
                        !foodSearchController.isLoading.value) {
                      foodSearchController.loadMore();
                    }
                    return false;
                  },
                  child: ListView.builder(
                    itemCount: foods.length,
                    itemBuilder: (BuildContext context, int index) {
                      final food = foods[index];
                      return ListTile(
                        title: Text(food.name),
                        subtitle: Text(
                          '${food.calories.toStringAsFixed(0)} kcal • '
                          'P ${food.protein.toStringAsFixed(1)}g • '
                          'C ${food.carbs.toStringAsFixed(1)}g • '
                          'F ${food.fat.toStringAsFixed(1)}g',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () async {
                            const double grams = 100.0;
                            final FoodLog log = FoodLog(
                              food: food,
                              grams: grams,
                              calories: food.calories * grams / 100.0,
                            );
                            await mealController.addFood(mealName, log);
                            Get.back();
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

