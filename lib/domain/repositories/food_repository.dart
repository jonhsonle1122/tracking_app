import '../entities/food.dart';

abstract class FoodRepository {
  Future<List<Food>> searchFoods({
    required String query,
    required int page,
    required int pageSize,
  });
}

