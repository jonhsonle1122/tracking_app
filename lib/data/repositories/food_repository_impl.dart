import 'package:tracking_meal/data/datasources/food_remote_data_source.dart';
import 'package:tracking_meal/domain/entities/food.dart';
import 'package:tracking_meal/domain/repositories/food_repository.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodRemoteDataSource remoteDataSource;

  final Map<String, List<Food>> _cache = {};

  FoodRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Food>> searchFoods({
    required String query,
    required int page,
    required int pageSize,
  }) async {
    final String cacheKey = '$query-$page-$pageSize';
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    final List<Food> foods = await remoteDataSource.searchFoods(
      query: query,
      page: page,
      pageSize: pageSize,
    );
    _cache[cacheKey] = foods;
    return foods;
  }
}

