import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_repository.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_state.dart';

final homeControllerAsyncProvider = AsyncNotifierProvider<HomeControllerAsync, HomeState>(() => HomeControllerAsync());

class HomeControllerAsync extends AsyncNotifier<HomeState> {
  late final HomeRepository _repository;

  @override
  Future<HomeState> build() async {
    _repository = ref.watch(homeRepositoryProvider);
    state = AsyncValue.loading();
    await _repository.fetchFavoriteItems();
    return HomeState();
  }
}
