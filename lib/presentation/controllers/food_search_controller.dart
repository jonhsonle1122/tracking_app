import 'package:get/get.dart';
import 'package:tracking_meal/core/utils/debounce.dart';
import 'package:tracking_meal/domain/entities/food.dart';
import 'package:tracking_meal/domain/usecases/search_foods_usecase.dart';

class FoodSearchController extends GetxController {
  final SearchFoodsUseCase searchFoodsUseCase;

  FoodSearchController(this.searchFoodsUseCase);

  final RxString query = ''.obs;
  final RxList<Food> foods = <Food>[].obs;
  final RxBool isLoading = false.obs;
  final RxnString error = RxnString();

  final RxInt _page = 1.obs;
  final int _pageSize = 20;
  bool _hasMore = true;

  late final Debouncer _debouncer;

  @override
  void onInit() {
    _debouncer = Debouncer(delay: const Duration(milliseconds: 400));
    super.onInit();
  }

  @override
  void onClose() {
    _debouncer.dispose();
    super.onClose();
  }

  void onQueryChanged(String value) {
    query.value = value;
    _debouncer(() {
      _page.value = 1;
      _hasMore = true;
      foods.clear();
      if (value.trim().isNotEmpty) {
        _search(isLoadMore: false);
      }
    });
  }

  Future<void> loadMore() async {
    if (!_hasMore || isLoading.value || query.value.trim().isEmpty) return;
    _page.value++;
    await _search(isLoadMore: true);
  }

  Future<void> _search({required bool isLoadMore}) async {
    try {
      isLoading.value = true;
      error.value = null;
      final result = await searchFoodsUseCase(
        query.value.trim(),
        _page.value,
        _pageSize,
      );
      if (result.length < _pageSize) {
        _hasMore = false;
      }
      if (isLoadMore) {
        foods.addAll(result);
      } else {
        foods.assignAll(result);
      }
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}

