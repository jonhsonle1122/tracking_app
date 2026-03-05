import 'package:dio/dio.dart';
import 'package:tracking_meal/core/constants/api_endpoints.dart';
import 'package:tracking_meal/core/network/api_exception.dart';
import 'package:tracking_meal/data/models/food_model.dart';
import 'package:tracking_meal/domain/entities/food.dart';

abstract class FoodRemoteDataSource {
  Future<List<Food>> searchFoods({
    required String query,
    required int page,
    required int pageSize,
  });
}

class FoodRemoteDataSourceImpl implements FoodRemoteDataSource {
  final Dio dio;

  FoodRemoteDataSourceImpl(this.dio);

  @override
  Future<List<Food>> searchFoods({
    required String query,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await dio.post(
        ApiEndpoints.foodSearch,
        data: {
          'query': query,
          'pageNumber': page,
          'pageSize': pageSize,
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data =
            response.data as Map<String, dynamic>;
        final List<dynamic> foodsJson = data['foods'] ?? [];
        return foodsJson
            .map(
              (dynamic e) =>
                  FoodModel.fromUsdaJson(e as Map<String, dynamic>),
            )
            .toList();
      } else {
        throw ApiException(
          'Unexpected status code',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ApiException(
        e.message ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    }
  }
}

