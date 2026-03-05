import 'package:tracking_meal/domain/entities/food.dart';
import 'package:tracking_meal/domain/repositories/food_repository.dart';

class SearchFoodsUseCase {
  final FoodRepository repository;

  const SearchFoodsUseCase(this.repository);

  Future<List<Food>> call(String query, int page, int pageSize) {
    return repository.searchFoods(
      query: query,
      page: page,
      pageSize: pageSize,
    );
  }
}

