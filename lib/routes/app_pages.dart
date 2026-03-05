import 'package:get/get.dart';
import 'package:tracking_meal/presentation/pages/daily_dashboard_page.dart';
import 'package:tracking_meal/presentation/pages/food_search_page.dart';
import 'package:tracking_meal/presentation/pages/user_setup_page.dart';
import 'package:tracking_meal/routes/app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.userSetup,
      page: () => const UserSetupPage(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.dashboard,
      page: () => const DailyDashboardPage(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.foodSearch,
      page: () => const FoodSearchPage(),
    ),
  ];
}

