import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tracking_meal/core/network/dio_client.dart';
import 'package:tracking_meal/data/datasources/food_remote_data_source.dart';
import 'package:tracking_meal/data/repositories/food_repository_impl.dart';
import 'package:tracking_meal/data/repositories/meal_repository_impl.dart';
import 'package:tracking_meal/data/repositories/user_repository_impl.dart';
import 'package:tracking_meal/domain/repositories/food_repository.dart';
import 'package:tracking_meal/domain/repositories/meal_repository.dart';
import 'package:tracking_meal/domain/repositories/user_repository.dart';
import 'package:tracking_meal/domain/usecases/add_food_to_meal_usecase.dart';
import 'package:tracking_meal/domain/usecases/get_daily_summary_usecase.dart';
import 'package:tracking_meal/domain/usecases/search_foods_usecase.dart';
import 'package:tracking_meal/domain/usecases/update_user_profile_usecase.dart';
import 'package:tracking_meal/presentation/controllers/food_search_controller.dart';
import 'package:tracking_meal/presentation/controllers/meal_controller.dart';
import 'package:tracking_meal/presentation/controllers/nutrition_controller.dart';
import 'package:tracking_meal/presentation/controllers/user_controller.dart';
import 'package:tracking_meal/routes/app_pages.dart';
import 'package:tracking_meal/routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _initDependencies();
  runApp(const MyApp());
}

void _initDependencies() {
  // Đọc API key từ --dart-define để không hardcode trong source
  const String apiKey =
      String.fromEnvironment('USDA_API_KEY', defaultValue: 'DEMO_KEY');

  final DioClient dioClient = DioClient(apiKey);
  Get.put(dioClient.dio, permanent: true);

  // repositories
  Get.put<UserRepository>(UserRepositoryImpl(), permanent: true);
  Get.put<MealRepository>(MealRepositoryImpl(), permanent: true);

  final FoodRemoteDataSource remoteDataSource =
      FoodRemoteDataSourceImpl(Get.find());
  Get.put<FoodRepository>(
    FoodRepositoryImpl(remoteDataSource),
    permanent: true,
  );

  // usecases
  Get.put<SearchFoodsUseCase>(
    SearchFoodsUseCase(Get.find<FoodRepository>()),
    permanent: true,
  );
  Get.put<UpdateUserProfileUseCase>(
    UpdateUserProfileUseCase(Get.find<UserRepository>()),
    permanent: true,
  );
  Get.put<GetDailySummaryUseCase>(
    GetDailySummaryUseCase(Get.find<MealRepository>()),
    permanent: true,
  );
  Get.put<AddFoodToMealUseCase>(
    AddFoodToMealUseCase(Get.find<MealRepository>()),
    permanent: true,
  );

  // controllers
  Get.put<UserController>(
    UserController(
      updateUserProfileUseCase: Get.find<UpdateUserProfileUseCase>(),
      userRepository: Get.find<UserRepository>(),
    ),
    permanent: true,
  );
  Get.put<MealController>(
    MealController(
      mealRepository: Get.find<MealRepository>(),
      addFoodToMealUseCase: Get.find<AddFoodToMealUseCase>(),
    ),
    permanent: true,
  );
  Get.put<NutritionController>(
    NutritionController(Get.find<GetDailySummaryUseCase>()),
    permanent: true,
  );
  Get.put<FoodSearchController>(
    FoodSearchController(Get.find<SearchFoodsUseCase>()),
    permanent: true,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Meal Tracking',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.userSetup,
      getPages: AppPages.pages,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
    );
  }
}